From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipmicfg: fix broken pkg: 1.34.0 -> 1.34.2
Date: Tue, 05 Sep 2023 22:37:08 +0000
Message-ID: <242521.rc1316487710@nixpkgs.nixlore.dev>
In-Reply-To: <242521.patch.64e8783a57c8@nixpkgs.nixlore.dev>
References: <242521@nixpkgs.nixlore.dev> <242521.patch.64e8783a57c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242521#discussion_r1316487710
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ipmicfg/default.nix b/pkgs/applications/misc/ipmicfg/default.nix
> @@ -22,14 +23,15 @@ stdenv.mkDerivation rec {
>      ln -s "$out/opt/ipmicfg/IPMICFG-Linux.x86_64" "$out/bin/ipmicfg"

For some reason i cannot run the binary. Has this been an issue for long?

```suggestion
    chmod +x "$out/opt/ipmicfg/IPMICFG-Linux.x86_64"
    ln -s "$out/opt/ipmicfg/IPMICFG-Linux.x86_64" "$out/bin/ipmicfg"
```
