From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jiri: init at unstable-2022-07-26
Date: Mon, 01 Aug 2022 21:08:29 +0000
Message-ID: <132847.rc934921311@nixpkgs.nixlore.dev>
In-Reply-To: <132847.patch.80348f61b1de@nixpkgs.nixlore.dev>
References: <132847@nixpkgs.nixlore.dev> <132847.patch.80348f61b1de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132847#discussion_r934921311
X-GitHub-Login: SuperSandro2000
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

I don't get why we do this.
