From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] laspy: init at 2.3.0
Date: Fri, 27 Jan 2023 19:03:18 +0000
Message-ID: <212331.rc1089319422@nixpkgs.nixlore.dev>
In-Reply-To: <212331.rc1088958702@nixpkgs.nixlore.dev>
References: <212331@nixpkgs.nixlore.dev> <212331.rc1088958702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212331#discussion_r1089319422
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/laspy/default.nix b/pkgs/development/python-modules/laspy/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [ pname "laszip" ];
> +
> +  meta = with lib; {
> +    description = "a pythonic interface for reading/modifying/creating .LAS LIDAR files";
> +    homepage = "https://github.com/laspy/laspy";
> +    license = licenses.laspy;

good catch
