From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: 2021.3.4 -> 2021.4.0
Date: Thu, 08 Apr 2021 09:41:33 +0000
Message-ID: <118758.rc609513092@nixpkgs.nixlore.dev>
In-Reply-To: <118758.patch.61cf21b1fa3c@nixpkgs.nixlore.dev>
References: <118758@nixpkgs.nixlore.dev> <118758.patch.61cf21b1fa3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118758#discussion_r609513092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiodiscover/default.nix b/pkgs/development/python-modules/aiodiscover/default.nix
> @@ -10,24 +10,16 @@
> [...]
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "0qg2wm6ddsfai788chylr5ynrvakwg91q3dszz7dxzbkfdcxixj3";
> +    sha256 = "186agrjx818vn00d3pqlka5ir48rgpbfyn1cifkn9ylsxg9cz3ph";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Please remove fetchpatch from inputs.
