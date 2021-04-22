From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whois: 0.9.7 -> 0.9.13
Date: Thu, 22 Apr 2021 20:12:07 +0000
Message-ID: <120215.rc618707352@nixpkgs.nixlore.dev>
In-Reply-To: <120215.patch.23bb006e9e8e@nixpkgs.nixlore.dev>
References: <120215@nixpkgs.nixlore.dev> <120215.patch.23bb006e9e8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120215#discussion_r618707352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/whois/default.nix b/pkgs/development/python-modules/whois/default.nix
> @@ -7,13 +7,14 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "DannyCork";
>      repo = "python-whois";
> -    rev = version;
> -    sha256 = "1rbc4xif4dn455vc8dhxdvwszrb0nik5q9fy12db6mxfx6zikb7z";
> +    # https://github.com/DannyCork/python-whois/issues/159
> +    rev = "9.9.10";

```suggestion
    rev = version;
```
