From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guestfs-tools: init at 1.48.2
Date: Fri, 07 Oct 2022 10:44:12 +0000
Message-ID: <194457.c1271428160@nixpkgs.nixlore.dev>
In-Reply-To: <194457@nixpkgs.nixlore.dev>
References: <194457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194457#issuecomment-1271428160
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to enable `doCheck` and I am getting the following error:
> 
> ```
> Fatal error: exception Guestfs.Error("cannot find any suitable libguestfs supermin, fixed or old-style appliance on LIBGUESTFS_PATH (search path: /nix/store/sz6mx0gahnv0swwwhfh51sfw5l0c0il4-libguestfs-1.48.4/lib/guestfs)")
> ```
> 
> Should we use `libguestfs-with-appliance` rather than `libguestfs` in `buildInputs` ?

I tried both, it doesn't work too.
