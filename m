From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rst2html5: fix download now that it is a wheel
Date: Sat, 27 Feb 2021 16:21:14 +0000
Message-ID: <114536.rc584152104@nixpkgs.nixlore.dev>
In-Reply-To: <114536.patch.20dba8a982b1@nixpkgs.nixlore.dev>
References: <114536@nixpkgs.nixlore.dev> <114536.patch.20dba8a982b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114536#discussion_r584152104
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/rst2html5/default.nix b/pkgs/tools/text/rst2html5/default.nix
> @@ -9,6 +9,7 @@ in python3Packages.buildPythonPackage {
>  
>    src = python3Packages.fetchPypi {
>      inherit pname version;
> +    format = "wheel";

```suggestion
    inherit pname version format;
```

Seriously, I am shamed.
