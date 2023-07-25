From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_nixos/generic-extlinux-compatible:_implement_ap?= =?utf-8?q?pend_secrets_to_initrd=E2=80=A6?=
Date: Tue, 25 Jul 2023 11:34:39 +0000
Message-ID: <240358.rc1273400046@nixpkgs.nixlore.dev>
In-Reply-To: <240358.patch.5a1a340e3691@nixpkgs.nixlore.dev>
References: <240358@nixpkgs.nixlore.dev> <240358.patch.5a1a340e3691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240358#discussion_r1273400046
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -76,6 +76,8 @@
> 
>  - `services.nginx` gained a `defaultListen` option at server-level with support for PROXY protocol listeners, also `proxyProtocol` is now exposed in `services.nginx.virtualHosts.<name>.listen` option. It is now possible to run PROXY listeners and non-PROXY listeners at a server-level, see [#213510](https://github.com/NixOS/nixpkgs/pull/213510/) for more details.
> 
> +- `genric-extlinux-compatible` bootloader (and raspberry pi with uboot) supports appending secrets to the initramfs

```suggestion
- `generic-extlinux-compatible` bootloader (and raspberry pi with uboot) supports appending secrets to the initramfs
```
