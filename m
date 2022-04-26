From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] setuptoolsDepsVersionHook: init
Date: Tue, 26 Apr 2022 00:11:17 +0000
Message-ID: <170346.rc858116434@nixpkgs.nixlore.dev>
In-Reply-To: <170346.patch.2db12bd4dc54@nixpkgs.nixlore.dev>
References: <170346@nixpkgs.nixlore.dev> <170346.patch.2db12bd4dc54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170346#discussion_r858116434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/testtools/default.nix b/pkgs/development/python-modules/testtools/default.nix
> @@ -26,9 +28,7 @@ buildPythonPackage rec {
>    checkInputs = [ testscenarios ];
>  
>    # testtools 2.0.0 and up has a circular run-time dependency on futures

```suggestion
```
The code is about something else.
