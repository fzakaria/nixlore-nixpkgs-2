From: "spacefrogg" <spacefrogg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goredo: init at 1.21.0
Date: Wed, 29 Dec 2021 14:14:06 +0000
Message-ID: <141769.rc776346185@nixpkgs.nixlore.dev>
In-Reply-To: <141769.rc776254759@nixpkgs.nixlore.dev>
References: <141769@nixpkgs.nixlore.dev> <141769.rc776254759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141769#discussion_r776346185
X-GitHub-Login: spacefrogg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/goredo/default.nix b/pkgs/development/tools/build-managers/goredo/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +}:
> +
> +buildGoModule rec {
> +  pname = "goredo";
> +  version = "1.21.0";
> +
> +  src = fetchurl {
> +    url = "http://www.goredo.cypherpunks.ru/download/${pname}-${version}.tar.zst";

We have not, the author uses his own chain of trust.
