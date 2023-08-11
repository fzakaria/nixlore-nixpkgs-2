From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frozen: init at unstable-2021-02-23
Date: Fri, 11 Aug 2023 12:28:40 +0000
Message-ID: <248326.rc1291281057@nixpkgs.nixlore.dev>
In-Reply-To: <248326.rc1289883814@nixpkgs.nixlore.dev>
References: <248326@nixpkgs.nixlore.dev> <248326.rc1289883814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248326#discussion_r1291281057
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/frozen/default.nix b/pkgs/development/libraries/frozen/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, meson
> +, ninja
> +, writeText
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "frozen";
> +  version = "unstable-2021-02-23";

That's beyond the point, we just need to track it on the long run.
