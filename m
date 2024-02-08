From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] nixos/system/boot/bootloaders: init
Date: Thu, 08 Feb 2024 17:38:01 +0000
Message-ID: <244907.rc1483357156@nixpkgs.nixlore.dev>
In-Reply-To: <244907.patch.67f46c173ecd@nixpkgs.nixlore.dev>
References: <244907@nixpkgs.nixlore.dev> <244907.patch.67f46c173ecd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244907#discussion_r1483357156
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/bootloaders.md b/nixos/modules/system/boot/loader/bootloaders.md
> @@ -0,0 +1,112 @@
> [...]
> +path, i.e. `$toplevel/boot.json` and generate the boot entries based only on
> +that document to avoid observing unstable pieces of data.
> +
> +If you need data that's not present in the bootspec document, consider setting a bootspec extension
> +and/or assert for its existence at evaluation time in your NixOS module.
> +
> +It is recommended to consider the consequences of using an installation script
> +written in a language requiring a lot of dependencies, this implies that your

```suggestion
written in a language requiring a lot of dependencies, as this implies that your
```
