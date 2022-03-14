From: "auroraanna" <auroraanna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfetch: init at unstable-2022-03-24
Date: Mon, 14 Mar 2022 17:07:01 +0000
Message-ID: <164132.c1067071938@nixpkgs.nixlore.dev>
In-Reply-To: <164132@nixpkgs.nixlore.dev>
References: <164132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164132#issuecomment-1067071938
X-GitHub-Login: auroraanna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
error: builder for '/nix/store/62r0zzjir1vxgcvms7lav37k1x32divk-ipfetch-unstable-2022-03-14.drv' failed with exit code 127;
       last 5 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/ikl2z4p83qfclqdp3jdmv87pjcfwax5y-source
       > source root is source
       > patching sources
       > /nix/store/ll64yd7b7ayq2mksv3rmz6h3mybji8g2-stdenv-linux/setup: line 86: $'\r': command not found
       For full logs, run 'nix log /nix/store/62r0zzjir1vxgcvms7lav37k1x32divk-ipfetch-unstable-2022-03-14.drv'.
error: 1 dependencies of derivation '/nix/store/yiwyv93cnpfc2pkf8fh9f9zrjcgqxdbf-review-shell.drv' failed to build
```
log:
```
22-03-14.drv
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/ikl2z4p83qfclqdp3jdmv87pjcfwax5y-source
source root is source
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
/nix/store/ll64yd7b7ayq2mksv3rmz6h3mybji8g2-stdenv-linux/setup: line 86: $'\r': command not found
```
I don't understand this. There is no `$'\r'` in `/nix/store/ll64yd7b7ayq2mksv3rmz6h3mybji8g2-stdenv-linux/setup`.
