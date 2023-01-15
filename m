From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ceph: add missing python library
Date: Sun, 15 Jan 2023 21:41:50 +0000
Message-ID: <210705.rc1070695284@nixpkgs.nixlore.dev>
In-Reply-To: <210705.patch.c590d510379f@nixpkgs.nixlore.dev>
References: <210705@nixpkgs.nixlore.dev> <210705.patch.c590d510379f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210705#discussion_r1070695284
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/ceph/default.nix b/pkgs/tools/filesystems/ceph/default.nix
> @@ -115,6 +115,7 @@ let
>    ceph-python-env = python.withPackages (ps: [

```suggestion
  ceph-python-env = python.withPackages (ps: [
    # Check .requires files below https://github.com/ceph/ceph/tree/main/debian for dependencies 
```
