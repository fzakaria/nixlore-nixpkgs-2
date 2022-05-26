From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python39Packages.pdfminer-six: 20220506 -> 20220524
Date: Thu, 26 May 2022 01:39:53 +0000
Message-ID: <174426.rc882243705@nixpkgs.nixlore.dev>
In-Reply-To: <174426.patch.825f7bf45cb9@nixpkgs.nixlore.dev>
References: <174426@nixpkgs.nixlore.dev> <174426.patch.825f7bf45cb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174426#discussion_r882243705
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -97,6 +97,7 @@ mapAliases ({
>    pam = python-pam; # added 2020-09-07.
>    PasteDeploy = pastedeploy; # added 2021-10-07
>    pathpy = path; # added 2022-04-12
> +  pdfminer = self.pdfminer-six; # added 2022-05-25

```suggestion
  pdfminer = pdfminer-six; # added 2022-05-25
```
