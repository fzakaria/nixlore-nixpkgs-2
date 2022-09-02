From: "diffusedlight" <diffusedlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/docs: updated MBR partitioning steps
Date: Fri, 02 Sep 2022 10:32:51 +0000
Message-ID: <188314.rc961537280@nixpkgs.nixlore.dev>
In-Reply-To: <188314.rc955452473@nixpkgs.nixlore.dev>
References: <188314@nixpkgs.nixlore.dev> <188314.rc955452473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188314#discussion_r961537280
X-GitHub-Login: diffusedlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.chapter.md b/nixos/doc/manual/installation/installing.chapter.md
> @@ -183,7 +183,13 @@ update /etc/fstab.
>      # parted /dev/sda -- mkpart primary 1MB -8GB
>      ```
>  
> -3.  Finally, add a *swap* partition. The size required will vary
> +3.  Set the *root* partition's boot flag to on. This allows the disk to be booted from.

That's fair enough, I'll remove the emphasis on a new commit.
