From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfsbackup: unstable-2020-09-30 -> unstable-2021-05-26
Date: Thu, 23 Jun 2022 19:58:26 +0000
Message-ID: <177207.rc905405911@nixpkgs.nixlore.dev>
In-Reply-To: <177207.patch.8a40b9f1e618@nixpkgs.nixlore.dev>
References: <177207@nixpkgs.nixlore.dev> <177207.patch.8a40b9f1e618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177207#discussion_r905405911
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/zfsbackup/default.nix b/pkgs/tools/backup/zfsbackup/default.nix
> @@ -1,26 +1,33 @@
> [...]
> +  doCheck = false;
>  
>    meta = with lib; {
>      description = "Backup ZFS snapshots to cloud storage such as Google, Amazon, Azure, etc";
>      homepage = "https://github.com/someone1/zfsbackup-go";
>      license = licenses.mit;
> -    maintainers = [ maintainers.xfix ];
> -    mainProgram = "zfsbackup-go";

it's nice to keep the mainProgram?
