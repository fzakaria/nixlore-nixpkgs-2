From: "tnias" <tnias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pyperscan: init at 0.2.2
Date: Tue, 23 May 2023 10:14:48 +0000
Message-ID: <232314.rc1201998021@nixpkgs.nixlore.dev>
In-Reply-To: <232314.rc1201046991@nixpkgs.nixlore.dev>
References: <232314@nixpkgs.nixlore.dev> <232314.rc1201046991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232314#discussion_r1201998021
X-GitHub-Login: tnias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vectorscan/default.nix b/pkgs/development/libraries/vectorscan/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    ragel
> +    util-linux
> +    python3
> +  ];
> +
> +  buildInputs = [
> +    boost
> +  ];

After adding libiconv ofborg is happy. => resolving this thread
