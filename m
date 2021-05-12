From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tlsh: 4.5.0 -> 4.6.0
Date: Wed, 12 May 2021 21:09:59 +0000
Message-ID: <122745.rc631404212@nixpkgs.nixlore.dev>
In-Reply-To: <122745.patch.974a9f168af9@nixpkgs.nixlore.dev>
References: <122745@nixpkgs.nixlore.dev> <122745.patch.974a9f168af9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122745#discussion_r631404212
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tlsh/default.nix b/pkgs/development/python-modules/tlsh/default.nix
> @@ -6,13 +6,13 @@
>  
>  buildPythonPackage {

```suggestion
buildPythonPackage rec {
```
