From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] laspy: init at 2.3.0
Date: Tue, 31 Jan 2023 12:23:37 +0000
Message-ID: <212331.rc1091850819@nixpkgs.nixlore.dev>
In-Reply-To: <212331.patch.22ba026243ef@nixpkgs.nixlore.dev>
References: <212331@nixpkgs.nixlore.dev> <212331.patch.22ba026243ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212331#discussion_r1091850819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/laszip/default.nix b/pkgs/development/python-modules/laszip/default.nix
> @@ -0,0 +1,61 @@
> [...]
> +
> +  format = "pyproject";
> +
> +  src = fetchFromGitHub {
> +    rev = version;
> +    repo = pname;
> +    owner = "tmontaigu";
> +    sha256 = "sha256-ujKoUm2Btu25T7ZrSGqjRc3NR1qqsQU8OwHQDSx8grY=";

```suggestion
    owner = "tmontaigu";
    repo = pname;
    rev = version;
    sha256 = "sha256-ujKoUm2Btu25T7ZrSGqjRc3NR1qqsQU8OwHQDSx8grY=";
```
