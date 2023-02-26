From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjcat: 0.1.12 -> 0.1.13
Date: Sun, 26 Feb 2023 00:29:33 +0000
Message-ID: <218329.c1445235071@nixpkgs.nixlore.dev>
In-Reply-To: <218329@nixpkgs.nixlore.dev>
References: <218329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218329#issuecomment-1445235071
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installed test failure [not a regression](https://github.com/NixOS/nixpkgs/pull/190895) ([build log](https://github.com/hughsie/libjcat/pull/67#issuecomment-1113485850)):

```
ok 9 /jcat/engine{pkcs7-self-signed}
# Jcat-DEBUG: reading /nix/store/4l2kr0ykny1vbw25q0nd58s658i4m8r9-libjcat-0.1.13-installedTests/libexec/installed-tests/libjcat/colorhug/firmware.bin with 8000 bytes
(/nix/store/4l2kr0ykny1vbw25q0nd58s658i4m8r9-libjcat-0.1.13-installedTests/libexec/installed-tests/libjcat/jcat-self-test:751): Jcat-DEBUG: 22:12:26.489: reading /nix/store/4l2kr0ykny1vbw25q0nd58s658i4m8r9-libjcat-0.1.13-installedTests/libexec/installed-tests/libjcat/colorhug/firmware.bin with 8000 bytes
# Jcat-DEBUG: reading /nix/store/4l2kr0ykny1vbw25q0nd58s658i4m8r9-libjcat-0.1.13-installedTests/libexec/installed-tests/libjcat/colorhug/firmware.bin.ed25519 with 64 bytes
(/nix/store/4l2kr0ykny1vbw25q0nd58s658i4m8r9-libjcat-0.1.13-installedTests/libexec/installed-tests/libjcat/jcat-self-test:751): Jcat-DEBUG: 22:12:26.490: reading /nix/store/4l2kr0ykny1vbw25q0nd58s658i4m8r9-libjcat-0.1.13-installedTests/libexec/installed-tests/libjcat/colorhug/firmware.bin.ed25519 with 64 bytes
Bail out! Jcat:ERROR:../libjcat/jcat-self-test.c:620:jcat_ed25519_engine_func: assertion failed (error == NULL): no keys in keyring (g-io-error-quark, 13)
FAIL: libjcat/libjcat.test (Child process killed by signal 6)
```
