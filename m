From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nftables: add option to disable interactive
Date: Wed, 13 Sep 2023 10:10:39 +0000
Message-ID: <254769.rc1324291243@nixpkgs.nixlore.dev>
In-Reply-To: <254769.patch.1e0e8df19742@nixpkgs.nixlore.dev>
References: <254769@nixpkgs.nixlore.dev> <254769.patch.1e0e8df19742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254769#discussion_r1324291243
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nftables/default.nix b/pkgs/os-specific/linux/nftables/default.nix
> @@ -27,15 +28,16 @@ stdenv.mkDerivation rec {
>    buildInputs = [
>      libmnl libnftnl libpcap
>      gmp jansson libedit

```suggestion
    gmp jansson
```
otherwise we'll still always have libedit, no?
