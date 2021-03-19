From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] watson: 1.10.0 -> 2.0.0
Date: Fri, 19 Mar 2021 12:26:18 +0000
Message-ID: <116831.rc597637530@nixpkgs.nixlore.dev>
In-Reply-To: <116831.r616345226@nixpkgs.nixlore.dev>
References: <116831@nixpkgs.nixlore.dev> <116831.r616345226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116831#discussion_r597637530
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arrow/default.nix b/pkgs/development/python-modules/arrow/default.nix
> @@ -1,20 +1,20 @@
> [...]
>      inherit pname version;
> -    sha256 = "ff08d10cda1d36c68657d6ad20d74fbea493d980f8b2d45344e00d6ed2bf6ed4";
> +    sha256 = "0793badh4hgbk2c5g70hmbl7n3d4g5d87bcflld0w9rjwy59r71r";
>    };
>  
> -  propagatedBuildInputs = [ python-dateutil ]
> -    ++ lib.optionals isPy27 [ backports_functools_lru_cache ];
> +  propagatedBuildInputs = [ python-dateutil typing-extensions ];

typing-extensions is not required from 3.7 upwards.
