From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenJDK: expose more versions
Date: Mon, 01 Nov 2021 00:42:22 +0000
Message-ID: <143836.rc739901802@nixpkgs.nixlore.dev>
In-Reply-To: <143836.patch.b96fe51e0887@nixpkgs.nixlore.dev>
References: <143836@nixpkgs.nixlore.dev> <143836.patch.b96fe51e0887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143836#discussion_r739901802
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2111.section.md b/nixos/doc/manual/release-notes/rl-2111.section.md
> @@ -476,3 +476,5 @@ In addition to numerous new and upgraded packages, this release has the followin
>      - custom OVMF package (e.g.: `pkgs.OVMFFull` with HTTP, CSM and Secure Boot support) ([`virtualisation.libvirtd.qemu.ovmf.package`](options.html#opt-virtualisation.libvirtd.qemu.ovmf.package)).
>  
>  - The `cawbird` Twitter client now uses its own API keys to count as different application than upstream builds. This is done to evade application-level rate limiting. While existing accounts continue to work, users may want to remove and re-register their account in the client to enjoy a better user experience and benefit from this change.
> +
> +- More jdk and jre versions are versions are now exposed via `java-packages.compiler`.

```suggestion
- More jdk and jre versions are now exposed via `java-packages.compiler`.
```
