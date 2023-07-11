From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rotp: init at 1.04
Date: Tue, 11 Jul 2023 15:14:58 +0000
Message-ID: <213867.rc1259892507@nixpkgs.nixlore.dev>
In-Reply-To: <213867.rc1249567907@nixpkgs.nixlore.dev>
References: <213867@nixpkgs.nixlore.dev> <213867.rc1249567907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213867#discussion_r1259892507
X-GitHub-Login: SuperSandro2000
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

We should list all the licenses we know and can add a custom one for panet generator.

Also I think we can use src.rev to make sure we point to the right thing.
