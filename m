From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix broken seafile
Date: Fri, 24 Jun 2022 14:58:36 +0000
Message-ID: <178873.rc906148483@nixpkgs.nixlore.dev>
In-Reply-To: <178873.patch.070ce98ddaa4@nixpkgs.nixlore.dev>
References: <178873@nixpkgs.nixlore.dev> <178873.patch.070ce98ddaa4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178873#discussion_r906148483
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seahub/default.nix b/pkgs/applications/networking/seahub/default.nix
> @@ -69,6 +71,9 @@ python.pkgs.buildPythonApplication rec {
>    passthru = {
>      inherit python;
>      pythonPath = python3.pkgs.makePythonPath propagatedBuildInputs;

```suggestion
    pythonPath = python.pkgs.makePythonPath propagatedBuildInputs;
```
