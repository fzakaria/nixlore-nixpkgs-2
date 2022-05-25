From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.pdfminer-six: 20220506 -> 20220524
Date: Wed, 25 May 2022 06:57:27 +0000
Message-ID: <174426.rc881285127@nixpkgs.nixlore.dev>
In-Reply-To: <174426.patch.825f7bf45cb9@nixpkgs.nixlore.dev>
References: <174426@nixpkgs.nixlore.dev> <174426.patch.825f7bf45cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174426#discussion_r881285127
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pdfminer_six/default.nix b/pkgs/development/python-modules/pdfminer_six/default.nix
> @@ -10,15 +10,15 @@
>  
>  buildPythonPackage rec {
>    pname = "pdfminer_six";

```suggestion
  pname = "pdfminer-six";
```
