From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkedin-matrix: init at 0.5.1
Date: Tue, 16 Nov 2021 18:23:07 +0000
Message-ID: <134816.rc750547765@nixpkgs.nixlore.dev>
In-Reply-To: <134816.patch.0bf9f386055b@nixpkgs.nixlore.dev>
References: <134816@nixpkgs.nixlore.dev> <134816.patch.0bf9f386055b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134816#discussion_r750547765
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/linkedin-messaging/default.nix b/pkgs/development/python-modules/linkedin-messaging/default.nix
> @@ -0,0 +1,33 @@
> +{ lib, fetchFromGitHub, python3 }:

```suggestion
{ lib, fetchFromGitHub }:
```
This is now allowed in pythonPackages because it would always draw in python3(9). Please list the inputs individually.
