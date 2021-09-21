From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mergerfs: 2.32.4 -> 2.32.6
Date: Tue, 21 Sep 2021 22:10:59 +0000
Message-ID: <131636.rc713454827@nixpkgs.nixlore.dev>
In-Reply-To: <131636.patch.4b282cb759a4@nixpkgs.nixlore.dev>
References: <131636@nixpkgs.nixlore.dev> <131636.patch.4b282cb759a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131636#discussion_r713454827
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/mergerfs/tools.nix b/pkgs/tools/filesystems/mergerfs/tools.nix
> @@ -3,13 +3,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "mergerfs-tools";
> -  version = "20190411";
> +  version = "20210502";

```suggestion
  version = "unstable-2021-05-02";
```
