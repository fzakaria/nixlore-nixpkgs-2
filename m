From: "jtrees" <jtrees@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rotp: init at 1.04
Date: Tue, 04 Jul 2023 19:04:06 +0000
Message-ID: <213867.rc1252294483@nixpkgs.nixlore.dev>
In-Reply-To: <213867.rc1249567907@nixpkgs.nixlore.dev>
References: <213867@nixpkgs.nixlore.dev> <213867.rc1249567907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213867#discussion_r1252294483
X-GitHub-Login: jtrees
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/rotp/default.nix b/pkgs/games/rotp/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = ''Open-source modernization of the 1993 classic "Master of Orion", written in Java'';
> +    homepage = "https://www.remnantsoftheprecursors.com/";
> +    license = {
> +      fullName = "ROTP License";
> +      url = "https://github.com/rayfowler/rotp-public/blob/e3726fc22c2c44316306c50c79779e3da1c4c140/LICENSE";

I used a specific hash instead of pointing to master in case the license changes. Seemed more robust.
