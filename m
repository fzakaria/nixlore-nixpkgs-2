From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pgadmin: 6.21 -> 7.0
Date: Fri, 21 Apr 2023 08:46:39 +0000
Message-ID: <226675.rc1173507460@nixpkgs.nixlore.dev>
In-Reply-To: <226675.patch.a8cc62f9ce35@nixpkgs.nixlore.dev>
References: <226675@nixpkgs.nixlore.dev> <226675.patch.a8cc62f9ce35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226675#discussion_r1173507460
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-socketio/default.nix b/pkgs/development/python-modules/flask-socketio/default.nix
> @@ -26,6 +30,7 @@ buildPythonPackage rec {
>    nativeCheckInputs = [
>      coverage

```suggestion
```
We don't want to generate coverage
