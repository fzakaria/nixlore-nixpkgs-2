From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohomekit: 0.2.62 -> 0.2.66
Date: Mon, 31 May 2021 10:18:41 +0000
Message-ID: <124857.rc642382612@nixpkgs.nixlore.dev>
In-Reply-To: <124857.patch.cf10ad3c52cb@nixpkgs.nixlore.dev>
References: <124857@nixpkgs.nixlore.dev> <124857.patch.cf10ad3c52cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124857#discussion_r642382612
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohomekit/default.nix b/pkgs/development/python-modules/aiohomekit/default.nix
> @@ -11,18 +11,21 @@
> [...]
>      rev = version;
> -    sha256 = "sha256-01IzeR0iukPTkz8I7h93wZkgjz6flRAJN8unEX6d+cs=";
> +    sha256 = "sha256-N9g57QYErbDT3SwBMK/+XWzWCS1cOMw7aTeNUAPnf84=";
>    };
>  
> -  nativeBuildInputs = [ poetry ];
> +  nativeBuildInputs = [
> +    # The next release will be using poetry-core, https://github.com/Jc2k/aiohomekit/pull/26

Can we fetchpatch that commit?
