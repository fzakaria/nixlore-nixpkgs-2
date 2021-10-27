From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Wed, 27 Oct 2021 13:11:17 +0000
Message-ID: <140792.rc737450277@nixpkgs.nixlore.dev>
In-Reply-To: <140792.patch.9d8ec97bb7f7@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev> <140792.patch.9d8ec97bb7f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#discussion_r737450277
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -57,10 +60,24 @@
>  , # Shell code executed after the VM has finished.
>    postVM ? ""
>  
> +, # Copy the contents of `/nix/store` to the root of the image and

```suggestion
, # Copy the contents of the Nix store to the root of the image and
```
