From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.angrcli: enable passing tests
Date: Sun, 18 Jun 2023 13:12:44 +0000
Message-ID: <238404.rc1233281550@nixpkgs.nixlore.dev>
In-Reply-To: <238404.patch.c11a0100eebd@nixpkgs.nixlore.dev>
References: <238404@nixpkgs.nixlore.dev> <238404.patch.c11a0100eebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238404#discussion_r1233281550
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/angrcli/default.nix b/pkgs/development/python-modules/angrcli/default.nix
> @@ -41,10 +41,6 @@ buildPythonPackage rec {
>    '';
>  
>    disabledTests = [
> -    "test_sims"
> -    "test_proper_termination"
> -    "test_branching"
> -    "test_morph"
>    ];

```suggestion
```
