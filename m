From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [No Merge] pythonPackages.*: bump minor versions
Date: Mon, 05 Oct 2020 23:02:59 +0000
Message-ID: <99636.rc499917821@nixpkgs.nixlore.dev>
In-Reply-To: <99636@nixpkgs.nixlore.dev>
References: <99636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99636#discussion_r499917821
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rarfile/default.nix b/pkgs/development/python-modules/rarfile/default.nix
> @@ -8,13 +8,13 @@ assert !useUnrar -> libarchive != null;
>  
>  buildPythonPackage {

this is missing a rec, but would otherwise be correct
```suggestion
buildPythonPackage rec {
```
