From: "orthros" <orthros@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jiri: init at unstable-2022-07-26
Date: Wed, 03 Aug 2022 00:19:57 +0000
Message-ID: <132847.rc936132518@nixpkgs.nixlore.dev>
In-Reply-To: <132847.rc934921311@nixpkgs.nixlore.dev>
References: <132847@nixpkgs.nixlore.dev> <132847.rc934921311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132847#discussion_r936132518
X-GitHub-Login: orthros
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/jiri/default.nix b/pkgs/applications/version-management/jiri/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "jiri";
> +  version = "unstable-2022-07-26";
> +
> +  src =
> +    let
> +      base = "https://chrome-infra-packages.appspot.com/dl/fuchsia/tools/jiri";
> +      x86_64 = "amd64";

This was addressing the previous comment on moving the block into a `let in` that is in the mkDerivation directly and is not used in a giant fallback input.
