From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nspr, nss: test firefox in passthru
Date: Fri, 05 Aug 2022 22:54:26 +0000
Message-ID: <185323.c1207075363@nixpkgs.nixlore.dev>
In-Reply-To: <185323@nixpkgs.nixlore.dev>
References: <185323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185323#issuecomment-1207075363
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix-build -A nss.tests
this path will be fetched (58.71 MiB download, 248.99 MiB unpacked):
  /nix/store/mcqszh5gzac20ahl0msajkw2yv1w7204-firefox-esr-unwrapped-91.12.0esr
copying path '/nix/store/mcqszh5gzac20ahl0msajkw2yv1w7204-firefox-esr-unwrapped-91.12.0esr' from 'https://cache.nixos.org'...
^Cerror: interrupted by the user
```
```
❯ nix-build -A nss_latest.tests
these 2 paths will be fetched (120.83 MiB download, 523.01 MiB unpacked):
  /nix/store/28dgqy2bwjh7hym86fpryhp9rk16iik2-firefox-unwrapped-103.0.1
  /nix/store/x875zhyaxz00fs54h3b5zgpx2c3h2wi6-firefox-esr-unwrapped-102.1.0esr
copying path '/nix/store/x875zhyaxz00fs54h3b5zgpx2c3h2wi6-firefox-esr-unwrapped-102.1.0esr' from 'https://cache.nixos.org'...
copying path '/nix/store/28dgqy2bwjh7hym86fpryhp9rk16iik2-firefox-unwrapped-103.0.1' from 'https://cache.nixos.org'...
^Cerror: interrupted by the user
```
```
❯ nix-build -A nspr.tests
these 3 paths will be fetched (179.54 MiB download, 772.00 MiB unpacked):
  /nix/store/28dgqy2bwjh7hym86fpryhp9rk16iik2-firefox-unwrapped-103.0.1
  /nix/store/mcqszh5gzac20ahl0msajkw2yv1w7204-firefox-esr-unwrapped-91.12.0esr
  /nix/store/x875zhyaxz00fs54h3b5zgpx2c3h2wi6-firefox-esr-unwrapped-102.1.0esr
copying path '/nix/store/x875zhyaxz00fs54h3b5zgpx2c3h2wi6-firefox-esr-unwrapped-102.1.0esr' from 'https://cache.nixos.org'...
copying path '/nix/store/mcqszh5gzac20ahl0msajkw2yv1w7204-firefox-esr-unwrapped-91.12.0esr' from 'https://cache.nixos.org'...
copying path '/nix/store/28dgqy2bwjh7hym86fpryhp9rk16iik2-firefox-unwrapped-103.0.1' from 'https://cache.nixos.org'...
^Cerror: interrupted by the user
```
