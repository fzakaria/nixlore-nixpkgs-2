From: "ivan-tkatchev" <ivan-tkatchev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.apache-airflow: 1.10.5 -> 2.1.1
Date: Thu, 08 Jul 2021 11:59:48 +0000
Message-ID: <128632.rc666126692@nixpkgs.nixlore.dev>
In-Reply-To: <128632.rc666118586@nixpkgs.nixlore.dev>
References: <128632@nixpkgs.nixlore.dev> <128632.rc666118586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128632#discussion_r666126692
X-GitHub-Login: ivan-tkatchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-nvd3/default.nix b/pkgs/development/python-modules/python-nvd3/default.nix
> @@ -1,20 +1,18 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "05bph75x6ss0nbavwylsbam28h4bvh88nfjgmas5bwhfgvs5zmzv";
> +  src = fetchFromGitHub {
> +    owner = "areski";
> +    repo = "python-nvd3";
> +    rev = "dc8e772597ed72f413b229856fc9a3318e57fcfc";

I compared with the tar.gz on PyPi - python source files are identical, only the build and test supporting files differ.
