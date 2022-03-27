From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pscale: 0.89.0 -> 0.90.0
Date: Sun, 27 Mar 2022 14:18:15 +0000
Message-ID: <165916.c1079941143@nixpkgs.nixlore.dev>
In-Reply-To: <165916@nixpkgs.nixlore.dev>
References: <165916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165916#issuecomment-1079941143
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 165916` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- pscale
```
./results/pscale/bin/pscale
!! WARNING: You are using a self-compiled binary which is not officially supported.
!! To dismiss this warning, set PSCALE_DISABLE_DEV_WARNING=true
```
Perhaps we should wrap the executable with that variable?
