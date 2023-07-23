From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcard: init at 0.15.4
Date: Sun, 23 Jul 2023 19:23:41 +0000
Message-ID: <244267.rc1271546606@nixpkgs.nixlore.dev>
In-Reply-To: <244267.patch.893526b3971b@nixpkgs.nixlore.dev>
References: <244267@nixpkgs.nixlore.dev> <244267.patch.893526b3971b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244267#discussion_r1271546606
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vcard/default.nix b/pkgs/development/python-modules/vcard/default.nix
> @@ -0,0 +1,33 @@
> +{ buildPythonPackage
> +, fetchFromGitLab
> +, lib
> +, python

```suggestion
, python-dateutil
, pytestCheckHook
```
