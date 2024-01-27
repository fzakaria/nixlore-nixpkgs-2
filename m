From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gpt4all: init at 2.6.1
Date: Sat, 27 Jan 2024 20:47:17 +0000
Message-ID: <249553.rc1468640997@nixpkgs.nixlore.dev>
In-Reply-To: <249553.rc1347717179@nixpkgs.nixlore.dev>
References: <249553@nixpkgs.nixlore.dev> <249553.rc1347717179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249553#discussion_r1468640997
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gpt4all/default.nix b/pkgs/development/python-modules/gpt4all/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    requests
> +    tqdm
> +  ];
> +
> +  patches = [ ./disable-copy.patch ];

> `# It'd be nice if upstream was aware of this discomfort..`

Hmm I'm surprised this was my code suggestion back then :) It'd be nice if you had opened an issue upstream and linked to it.
