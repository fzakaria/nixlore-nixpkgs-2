From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] qemu: patch CVE-2020-1711
Date: Sun, 28 Jun 2020 05:58:28 +0000
Message-ID: <91093.rc446605009@nixpkgs.nixlore.dev>
In-Reply-To: <91093.patch.f9fd435ad4e7@nixpkgs.nixlore.dev>
References: <91093@nixpkgs.nixlore.dev> <91093.patch.f9fd435ad4e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91093#discussion_r446605009
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -84,6 +84,11 @@ stdenv.mkDerivation rec {
>        stripLen = 1;
>        extraPrefix = "slirp/";
>      })
> +    (fetchpatch {

do you mind adding a reason, and timeline for removing the patch?
```suggestion
    # fixes x,y,z . Can be removed next minor/patch.
    (fetchpatch {
```
