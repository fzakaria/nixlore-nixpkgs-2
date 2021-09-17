From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kerbrute: init at 0.0.2
Date: Fri, 17 Sep 2021 18:49:57 +0000
Message-ID: <138028.rc711280088@nixpkgs.nixlore.dev>
In-Reply-To: <138028.patch.c776833f2067@nixpkgs.nixlore.dev>
References: <138028@nixpkgs.nixlore.dev> <138028.patch.c776833f2067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138028#discussion_r711280088
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/kerbrute/default.nix b/pkgs/tools/security/kerbrute/default.nix
> @@ -0,0 +1,25 @@
> +{ lib, buildPythonApplication, fetchPypi, impacket }:
> +
> +buildPythonApplication rec {
> +  pname = "kerbrute";
> +  version = "0.0.2";
> +
> +  src = fetchPypi {

```suggestion
  src = python3.pkgs.fetchPypi {
```
