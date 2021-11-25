From: "poscat0x04" <poscat0x04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unbound-full is broken on unstable
Date: Thu, 25 Nov 2021 12:40:52 +0000
Message-ID: <147358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147358
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
unbound-full cannot be built on the unstable channel
error message:

```
/nix/store/js66s0xwjnzg0ggi2lq9bcvlk6x2za13-binutils-2.35.2/bin/ld: /build/testbound.vQYPwg.ltrans11.ltrans.o: in function `dtio_output_cb':
/build/unbound-1.13.2/dnstap/dtstream.c:1488: undefined reference to `dtio_disable_brief_write'
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix build .#unbound-full

### Expected behavior
It should obviously build

### Notify maintainers
cc @ehmry @fpletz @globin

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: unbound-full
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/147358
