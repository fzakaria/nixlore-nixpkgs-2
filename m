From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chispa: init at 0.8.3
Date: Fri, 18 Feb 2022 16:13:01 +0000
Message-ID: <160387.rc810142506@nixpkgs.nixlore.dev>
In-Reply-To: <160387.patch.38b4f512a510@nixpkgs.nixlore.dev>
References: <160387@nixpkgs.nixlore.dev> <160387.patch.38b4f512a510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160387#discussion_r810142506
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/chispa/default.nix b/pkgs/development/python-modules/chispa/default.nix
> @@ -0,0 +1,23 @@
> +{ buildPythonPackage, fetchFromGitHub, lib, poetry, ... }:

```suggestion
{ buildPythonPackage, fetchFromGitHub, lib, poetry }:
```
