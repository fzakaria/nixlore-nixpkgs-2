From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: teleport: hydra build fails
Date: Wed, 04 Aug 2021 11:57:27 +0000
Message-ID: <132652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/132652
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
 ❯ nix run ".#hydra-check" teleport
Build Status for nixpkgs.teleport.x86_64-linux on unstable
✖ (Failed) teleport-6.2.7 from 2021-07-29 - https://hydra.nixos.org/build/149041948

Last Builds:
✖ (Failed) teleport-6.2.7 from 2021-07-22 - https://hydra.nixos.org/build/148284356
✖ (Failed) teleport-6.2.7 from 2021-07-21 - https://hydra.nixos.org/build/148120062
✖ (Failed) teleport-6.2.7 from 2021-07-15 - https://hydra.nixos.org/build/147791606
✖ (Failed) teleport-6.2.7 from 2021-07-06 - https://hydra.nixos.org/build/147232108
✖ (Failed) teleport-6.2.7 from 2021-07-04 - https://hydra.nixos.org/build/146996985
✔ teleport-6.2.5 from 2021-06-26 - https://hydra.nixos.org/build/146494848
✖ (Failed) teleport-6.2.5 from 2021-06-22 - https://hydra.nixos.org/build/146098071
✖ (Failed) teleport-6.2.3 from 2021-06-17 - https://hydra.nixos.org/build/145771855
✖ (Failed) teleport-6.2.3 from 2021-06-13 - https://hydra.nixos.org/build/145346398
```

The error is:
```
--- FAIL: TestResolveDefaultAddrTimeoutBeforeAllRacersLaunched (0.28s)
panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: socket: too many open files [recovered]
        panic: httptest: failed to listen on a port: listen tcp6 [::1]:0: socket: too many open files
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: teleport
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/132652
