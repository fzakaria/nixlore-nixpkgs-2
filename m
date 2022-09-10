From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyan: init at 1.2.4
Date: Sat, 10 Sep 2022 11:20:48 +0000
Message-ID: <190027.rc967637538@nixpkgs.nixlore.dev>
In-Reply-To: <190027.rc964418003@nixpkgs.nixlore.dev>
References: <190027@nixpkgs.nixlore.dev> <190027.rc964418003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190027#discussion_r967637538
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/cyan/default.nix b/pkgs/applications/graphics/cyan/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    attrPath = pname;
> +  };
> +
> +  meta = with lib; {
> +    description = "Image viewer and converter, designed for prepress (print) work";
> +    homepage = "https://github.com/rodlie/cyan";
> +    license = licenses.cecill21;
> +    mainProgram = "Cyan";

I don't think this is necessary for gui applications.
