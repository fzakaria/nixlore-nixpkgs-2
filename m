From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Unbreak paperspace
Date: Mon, 02 Nov 2020 13:00:20 +0000
Message-ID: <102424.rc515954563@nixpkgs.nixlore.dev>
In-Reply-To: <102424.patch.47b09071f7df@nixpkgs.nixlore.dev>
References: <102424@nixpkgs.nixlore.dev> <102424.patch.47b09071f7df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102424#discussion_r515954563
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/click-help-colors/default.nix b/pkgs/development/python-modules/click-help-colors/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchPypi, buildPythonPackage

```suggestion
{ stdenv, fetchPypi, buildPythonPackage, isPy3k
```
