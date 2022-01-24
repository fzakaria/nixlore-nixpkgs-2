From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] systemd: 249 -> 250
Date: Mon, 24 Jan 2022 07:21:09 +0000
Message-ID: <156096.rc790466404@nixpkgs.nixlore.dev>
In-Reply-To: <156096.patch.f5c243d6c291@nixpkgs.nixlore.dev>
References: <156096@nixpkgs.nixlore.dev> <156096.patch.f5c243d6c291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156096#discussion_r790466404
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -415,7 +440,6 @@ stdenv.mkDerivation {
>      "-Dnetworkd=${lib.boolToString withNetworkd}"
>      "-Doomd=${lib.boolToString withOomd}"
>      "-Dpolkit=${lib.boolToString withPolkit}"
> -    "-Dcryptsetup=${lib.boolToString withCryptsetup}"

This option was just renamed and on staging we also use it:

```
"-Dlibcryptsetup=${lib.boolToString withCryptsetup}" 
```
