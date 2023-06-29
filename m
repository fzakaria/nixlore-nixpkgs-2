From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oranda: 0.0.3 -> 0.1.0
Date: Thu, 29 Jun 2023 17:11:14 +0000
Message-ID: <240558.r1505758565@nixpkgs.nixlore.dev>
In-Reply-To: <240558@nixpkgs.nixlore.dev>
References: <240558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240558#pullrequestreview-1505758565
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For me the build failes with a 404, did upstream change something?
```
nix-build -A oranda
these 3 derivations will be built:
  /nix/store/k942la49g3i9pdgmpxkfkzrw68khfg0c-source.drv
  /nix/store/0nh2ad75v0ypg7bgyqbxc583hkl3fab6-oranda-0.1.0-vendor.tar.gz.drv
  /nix/store/wc0zdw399xwsrnlby0vmgdchfljbxjgk-oranda-0.1.0.drv
building '/nix/store/k942la49g3i9pdgmpxkfkzrw68khfg0c-source.drv'...

trying https://github.com/axodotdev/oranda/archive/v0.1.0.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
  0    14    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404
error: cannot download source from any mirror
error: builder for '/nix/store/k942la49g3i9pdgmpxkfkzrw68khfg0c-source.drv' failed with exit code 1;
       last 8 log lines:
       >
       > trying https://github.com/axodotdev/oranda/archive/v0.1.0.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       >   0    14    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (22) The requested URL returned error: 404
       > error: cannot download source from any mirror
       For full logs, run 'nix log /nix/store/k942la49g3i9pdgmpxkfkzrw68khfg0c-source.drv'.
error: 1 dependencies of derivation '/nix/store/wc0zdw399xwsrnlby0vmgdchfljbxjgk-oranda-0.1.0.drv' failed to build
```
