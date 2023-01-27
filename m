From: "ckiee" <ckiee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/no-x-libs: add qtbase
Date: Fri, 27 Jan 2023 23:05:13 +0000
Message-ID: <212460.c1407172882@nixpkgs.nixlore.dev>
In-Reply-To: <212460@nixpkgs.nixlore.dev>
References: <212460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212460#issuecomment-1407172882
X-GitHub-Login: ckiee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes:
https://hydra.nixos.org/build/206858773/nixlog/1
```
ckie@cookiemonster ~/git/nixpkgs -> git checkout 9b97ad && nix-instantiate . -A nixosTests.acme
Note: switching to '9b97ad'.
 
You are in 'detached HEAD' state. You can look around, make experimental
[…]
ckie@cookiemonster ~/git/nixpkgs -> nix-store -r /nix/store/x9jf60bvnmc1z7w08mx84vff5ldpbdc5-vm-test-run-acme.drv
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/fl64ni6bxzm9wx8cyrwm5i72gmyirjf8-vm-test-run-acme
copying path '/nix/store/fl64ni6bxzm9wx8cyrwm5i72gmyirjf8-vm-test-run-acme' from 'https://cache.nixos.org'...
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/fl64ni6bxzm9wx8cyrwm5i72gmyirjf8-vm-test-run-acme
```
