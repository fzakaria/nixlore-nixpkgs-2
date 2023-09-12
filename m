From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] envoy: update broken deps hashes
Date: Tue, 12 Sep 2023 13:52:57 +0000
Message-ID: <254750.c1715771347@nixpkgs.nixlore.dev>
In-Reply-To: <254750@nixpkgs.nixlore.dev>
References: <254750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254750#issuecomment-1715771347
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sadly, this seems to be not reproducible:

```
[yuka@yuyu:~]$ nix build github:adamcstephens/nixpkgs/envoy/update-hashes#envoy.deps
error: hash mismatch in fixed-output derivation '/nix/store/ckvgbpvk61x1hbk7v3hy59l9693qrl31-envoy-1.26.4-deps.tar.gz.drv':
         specified: sha256-d8uj/uZP2bl5BqqzUwTigW61aYDUxeUh4XdWgKp0dcs=
            got:    sha256-nHfs4c7MnHuWeYQJW011CRWksDstsoI4iiYZNRA7DPM=

[yuka@yuyu:~]$ 
```
(x86_64-linux)
