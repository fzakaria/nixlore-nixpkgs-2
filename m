From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.builder: auto-login as the `builder` user
Date: Wed, 04 Jan 2023 03:03:46 +0000
Message-ID: <208772.rc1061102976@nixpkgs.nixlore.dev>
In-Reply-To: <208772.patch.0cbe359699dc@nixpkgs.nixlore.dev>
References: <208772@nixpkgs.nixlore.dev> <208772.patch.0cbe359699dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208772#discussion_r1061102976
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/special/darwin-builder.section.md b/doc/builders/special/darwin-builder.section.md
> @@ -28,19 +28,21 @@ Password:
> [...]
> +
> +[builder@nixos:~]$
>  ```
>  
> -> Note: When you need to stop the VM, type `Ctrl`-`a` + `c` to open the `qemu`
> -> prompt and then type `system_powerdown` followed by `Enter`, or run `shutdown now`
> -> as the `builder` user (e.g. `ssh -i keys/builder_ed25519 builder@localhost shutdown now`)
> +> Note: When you need to stop the VM, run `shutdown now` as the builder user.

Consistency?
```suggestion
> Note: When you need to stop the VM, run `shutdown now` as the `builder` user.
```
