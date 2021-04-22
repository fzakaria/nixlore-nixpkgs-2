From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dcs: init at unstable-2021-04-07
Date: Thu, 22 Apr 2021 10:18:48 +0000
Message-ID: <120007.rc618272876@nixpkgs.nixlore.dev>
In-Reply-To: <120007.rc617119486@nixpkgs.nixlore.dev>
References: <120007@nixpkgs.nixlore.dev> <120007.rc617119486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120007#discussion_r618272876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/dcs/default.nix b/pkgs/tools/text/dcs/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  vendorSha256 = "l2mziuisx0HzuP88rS5M+Wha6lu8P036wJYZlmzjWfs=";
> +
> +  # Depends on dcs binaries
> +  doCheck = false;
> +
> +  nativeBuildInputs = [
> +    python3.pkgs.slimit

I think python3Packages might be easier to overwrite but the difference is minimal.
