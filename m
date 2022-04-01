From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pylnk: Init at 0.4.2
Date: Fri, 01 Apr 2022 20:50:18 +0000
Message-ID: <166864.rc840910533@nixpkgs.nixlore.dev>
In-Reply-To: <166864.patch.d6ddf68c114b@nixpkgs.nixlore.dev>
References: <166864@nixpkgs.nixlore.dev> <166864.patch.d6ddf68c114b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166864#discussion_r840910533
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pylnk3/default.nix b/pkgs/development/python-modules/pylnk3/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  pythonImportsCheck = [
> +    "pylnk3"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Python library for reading and writing Windows shortcut files (.lnk)";
> +    homepage = "https://github.com/strayge/pylnk";
> +    license = with licenses; [ lgpl3 ];

I can't find any mentioning that later releases of the LGPL are supported.

```suggestion
    license = with licenses; [ lgpl3Only ];
```
