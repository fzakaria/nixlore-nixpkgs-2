From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pure-maps: init at 2.6.0
Date: Thu, 07 Jan 2021 13:32:17 +0000
Message-ID: <107836.rc553328231@nixpkgs.nixlore.dev>
In-Reply-To: <107836.patch.e31f16ec8546@nixpkgs.nixlore.dev>
References: <107836@nixpkgs.nixlore.dev> <107836.patch.e31f16ec8546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107836#discussion_r553328231
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/s2geometry/default.nix b/pkgs/development/libraries/s2geometry/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    owner = "google";
> +    repo = "s2geometry";
> +    rev = "v${version}";
> +    sha256 = "1mx61bnn2f6bd281qlhn667q6yfg1pxzd2js88l5wpkqlfzzhfaz";
> +  };
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/google/s2geometry/commit/a4dddf40647c68cd0104eafc31e9c8fb247a6308.patch";

Please add a comment why this is needed.
