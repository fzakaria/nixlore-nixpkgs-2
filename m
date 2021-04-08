From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] place-cursor-at: init at 1.0.1
Date: Thu, 08 Apr 2021 21:54:13 +0000
Message-ID: <118845.rc610140227@nixpkgs.nixlore.dev>
In-Reply-To: <118845.rc610101961@nixpkgs.nixlore.dev>
References: <118845@nixpkgs.nixlore.dev> <118845.rc610101961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118845#discussion_r610140227
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/place-cursor-at/default.nix b/pkgs/applications/misc/place-cursor-at/default.nix
> @@ -0,0 +1,14 @@
> [...]
> +    owner = "unclechu";
> +    repo = "place-cursor-at";
> +    rev = "v${version}";
> +    sha256 = "1kryqcjnj33v6dva8nfb46qjw7ar9x7lhrns1ncns53xy2mdl9f0";
> +  };
> +in
> +
> +callPackage src {}

@sternenseemann It’s now fixed. Please check.
