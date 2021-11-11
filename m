From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] patool: fix the non-use of hard-coded binary
Date: Thu, 11 Nov 2021 12:57:41 +0000
Message-ID: <145130.rc747477592@nixpkgs.nixlore.dev>
In-Reply-To: <145130.patch.87f831c38211@nixpkgs.nixlore.dev>
References: <145130@nixpkgs.nixlore.dev> <145130.patch.87f831c38211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145130#discussion_r747477592
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/patool/default.nix b/pkgs/development/python-modules/patool/default.nix
> @@ -36,7 +36,7 @@ buildPythonPackage rec {
>  
>    prePatch = ''

```suggestion
  postPatch = ''
```
