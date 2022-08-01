From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jiri: init at unstable-2022-07-26
Date: Mon, 01 Aug 2022 21:10:40 +0000
Message-ID: <132847.rc934922823@nixpkgs.nixlore.dev>
In-Reply-To: <132847.patch.80348f61b1de@nixpkgs.nixlore.dev>
References: <132847@nixpkgs.nixlore.dev> <132847.patch.80348f61b1de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132847#discussion_r934922823
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/jiri/default.nix b/pkgs/applications/version-management/jiri/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    let
> +      base = "https://chrome-infra-packages.appspot.com/dl/fuchsia/tools/jiri";
> +      x86_64 = "amd64";
> +      revision = "398e3ee5d9e738eee58ea6ef3bf7d43fbe8c3f12";
> +    in
> +    {
> +      "x86_64-linux" = fetchurl {
> +        name = "git_revision-${revision}.zip";

We can do this but it is not required. Usually we don't.
