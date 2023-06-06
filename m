From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lavat: Init at 2.0.0
Date: Tue, 06 Jun 2023 08:34:41 +0000
Message-ID: <196393.rc1219179932@nixpkgs.nixlore.dev>
In-Reply-To: <196393.rc1218538927@nixpkgs.nixlore.dev>
References: <196393@nixpkgs.nixlore.dev> <196393.rc1218538927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196393#discussion_r1219179932
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lavat/default.nix b/pkgs/tools/misc/lavat/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "lavat";
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "AngelJumbo";
> +    repo = "lavat";
> +    rev = "v${version}";
> +    sha256 = "sha256-xDjqKhwoaqCqo7tkpcEe2MBEpVTJUOpKtu7Fi9aPOPo=";

I am not aware of any docs on that. Many people just prefer `hash` because it is the new way of specifying `outputHash` and using `sha256` is redundant with SRI hashes.
