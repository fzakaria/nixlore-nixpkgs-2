From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pipdeptree: 2.3.1 -> 2.3.3
Date: Tue, 01 Nov 2022 12:13:13 +0000
Message-ID: <198933.rc1010360075@nixpkgs.nixlore.dev>
In-Reply-To: <198933.patch.7acf684bee16@nixpkgs.nixlore.dev>
References: <198933@nixpkgs.nixlore.dev> <198933.patch.7acf684bee16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198933#discussion_r1010360075
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pipdeptree/default.nix b/pkgs/development/python-modules/pipdeptree/default.nix
> @@ -23,7 +23,7 @@ buildPythonPackage rec {
>      owner = "naiquevin";

```suggestion
    owner = "tox-dev";
```
