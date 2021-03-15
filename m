From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pt2-clone: 1.28 -> 1.29
Date: Mon, 15 Mar 2021 21:56:37 +0000
Message-ID: <116445.rc594711048@nixpkgs.nixlore.dev>
In-Reply-To: <116445.patch.b9e76df8e977@nixpkgs.nixlore.dev>
References: <116445@nixpkgs.nixlore.dev> <116445.patch.b9e76df8e977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116445#discussion_r594711048
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/pt2-clone/default.nix b/pkgs/applications/audio/pt2-clone/default.nix
> @@ -8,13 +8,13 @@
> [...]
> +  version = "1.29";
>  
>    src = fetchFromGitHub {
>      owner = "8bitbubsy";
>      repo = "pt2-clone";
>      rev = "v${version}";
> -    sha256 = "1c2x43f46l7556kl9y9qign0g6ywdkh7ywkzv6c9y63n68ph20x2";
> +    sha256 = "sha256-xnw4UL30nUv/Ru6x/7d05gC0X9nREMdXO9QWBjVoIvo=";

@ryantm shouldn't this be `hash =` since it's using SRI?
