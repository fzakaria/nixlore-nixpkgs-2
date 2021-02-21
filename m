From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beancount: add myself to maintainers
Date: Sun, 21 Feb 2021 18:41:14 +0000
Message-ID: <113902.rc579847500@nixpkgs.nixlore.dev>
In-Reply-To: <113902.patch.f77c15ca3156@nixpkgs.nixlore.dev>
References: <113902@nixpkgs.nixlore.dev> <113902.patch.f77c15ca3156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113902#discussion_r579847500
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/beancount/default.nix b/pkgs/development/python-modules/beancount/default.nix
> @@ -42,7 +54,6 @@ buildPythonPackage rec {
>          generate a variety of reports from them, and provides a web interface.
>      '';
>      license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Only;
```
