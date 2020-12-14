From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ssh-copy-id: init at 8.4p1
Date: Mon, 14 Dec 2020 22:16:37 +0000
Message-ID: <105896.rc542861474@nixpkgs.nixlore.dev>
In-Reply-To: <105896.patch.7b61164e5706@nixpkgs.nixlore.dev>
References: <105896@nixpkgs.nixlore.dev> <105896.patch.7b61164e5706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105896#discussion_r542861474
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6251,6 +6251,8 @@ in
>        pam = if stdenv.isLinux then pam else null;
>      };
>  
> +  ssh-copy-id = openssh.ssh_copy_id;

Note, that how nix-env works will ignore which output selected since. I think `nix profile install` may not have this same issue.
