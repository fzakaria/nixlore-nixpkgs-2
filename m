From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/test-driver: fix allow_reboot
Date: Wed, 15 Mar 2023 11:46:45 +0000
Message-ID: <221251.rc1136926354@nixpkgs.nixlore.dev>
In-Reply-To: <221251.patch.64a4ae6f37de@nixpkgs.nixlore.dev>
References: <221251@nixpkgs.nixlore.dev> <221251.patch.64a4ae6f37de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221251#discussion_r1136926354
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/test-driver/test_driver/machine.py b/nixos/lib/test-driver/test_driver/machine.py
> @@ -154,14 +154,13 @@ def cmd(
>          # qemu options
>          qemu_opts = ""
>          qemu_opts += (

```suggestion
        qemu_opts = (
```
