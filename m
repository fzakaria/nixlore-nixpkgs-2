From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tts: 0.13.2 -> 0.13.3
Date: Sat, 22 Apr 2023 19:23:58 +0000
Message-ID: <227656.rc1174453314@nixpkgs.nixlore.dev>
In-Reply-To: <227656.patch.d4730d0cd096@nixpkgs.nixlore.dev>
References: <227656@nixpkgs.nixlore.dev> <227656.patch.d4730d0cd096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227656#discussion_r1174453314
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bangla/default.nix b/pkgs/development/python-modules/bangla/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    hash = "sha256-F8j9UBMhZgB31atqebdGu6cfnkk573isDZp1171xXag=";
> +  };
> +
> +  pythonImportsCheck = [ "bangla" ];
> +
> +  meta = with lib; {
> +    description = "Bangla is a package for Bangla language users with various functionalities including Bangla date and Bangla numeric conversation";
> +    homepage = "https://pypi.org/project/bangla/";

```suggestion
    homepage = "https://github.com/arsho/bangla";
```
