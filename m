From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsbackup: update unstable-2019-03-05 -> unstable-2020-09-30
Date: Mon, 09 Nov 2020 16:02:39 +0000
Message-ID: <103205.rc519925497@nixpkgs.nixlore.dev>
In-Reply-To: <103205.patch.dbef34ef3a28@nixpkgs.nixlore.dev>
References: <103205@nixpkgs.nixlore.dev> <103205.patch.dbef34ef3a28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103205#discussion_r519925497
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/zfsbackup/default.nix b/pkgs/tools/backup/zfsbackup/default.nix
> @@ -2,16 +2,16 @@
>  
>  buildGoPackage rec {
>    pname = "zfsbackup";
> -  version = "unstable-2019-03-05";
> -  rev = "78fea6e99f0a5a4c8513d3a3d1d45fb6750cfddf";
> +  version = "unstable-2020-11-02";

```suggestion
  version = "unstable-2020-09-30";
```

May as well match a date of last commit.
