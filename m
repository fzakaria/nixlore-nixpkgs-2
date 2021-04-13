From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.aiodiscover: 1.3.3 -> 1.3.4
Date: Tue, 13 Apr 2021 10:41:21 +0000
Message-ID: <119294.rc612332560@nixpkgs.nixlore.dev>
In-Reply-To: <119294.patch.54ecd5246d22@nixpkgs.nixlore.dev>
References: <119294@nixpkgs.nixlore.dev> <119294.patch.54ecd5246d22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119294#discussion_r612332560
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyroute2/default.nix b/pkgs/development/python-modules/pyroute2/default.nix
> @@ -1,22 +1,27 @@
> -{lib, buildPythonPackage, fetchPypi}:
> +{lib

```suggestion
{ lib
```
