From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.litemapy: init at 0.7.2b0, python3Packages.nbtlib: init at 2.0.4
Date: Fri, 30 Jun 2023 15:24:01 +0000
Message-ID: <240742.rc1247993664@nixpkgs.nixlore.dev>
In-Reply-To: <240742.patch.d0837b6bdfeb@nixpkgs.nixlore.dev>
References: <240742@nixpkgs.nixlore.dev> <240742.patch.d0837b6bdfeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240742#discussion_r1247993664
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/litemapy/default.nix b/pkgs/development/python-modules/litemapy/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  pythonImportsCheck = [ "litemapy" ];
> +
> +  meta = with lib; {
> +    description = "Litemapy's goal is to provide an easy to use way to read and edit Litematica's schematic file format";
> +    homepage = "https://github.com/SmylerMC/litemapy";
> +    changelog = "https://github.com/SmylerMC/litemapy/blob/${src.rev}/CHANGELOG.md";
> +    license = licenses.gpl3Only;
> +    maintainers = with maintainers; [ ];

missing maintainer here :p
