From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 1config: init at 0.21.0
Date: Tue, 06 Jun 2023 08:25:59 +0000
Message-ID: <123716.rc1219166520@nixpkgs.nixlore.dev>
In-Reply-To: <123716.patch.08a0c7ede4bc@nixpkgs.nixlore.dev>
References: <123716@nixpkgs.nixlore.dev> <123716.patch.08a0c7ede4bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123716#discussion_r1219166520
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/1config/default.nix b/pkgs/tools/misc/1config/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  version = "0.21.0";
> +
> +  buildInputs = [ stdenv.cc.cc.lib zlib ];
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  src = fetchurl {
> +    url = "https://github.com/BrunoBonacci/1config/releases/download/${version}/1cfg-Linux";
> +    sha256 = "0rynj8q903i3gypgmyvv43vk0hfz3q7bk2l65pmmk6fhyg9r2r9z";

use `hash` in place of `sha256`.
