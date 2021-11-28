From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: remove bash array compatibility hack
Date: Sun, 28 Nov 2021 02:01:51 +0000
Message-ID: <147629.c980822131@nixpkgs.nixlore.dev>
In-Reply-To: <147629@nixpkgs.nixlore.dev>
References: <147629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147629#issuecomment-980822131
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg fails with

```
/nix/store/0lhm0bsc0i3674m58z2kpyahfa3qssc5-bootstrap-stage0-stdenv-linux/setup: line 47: !hooksSlice: unbound variable
/nix/store/0lhm0bsc0i3674m58z2kpyahfa3qssc5-bootstrap-stage0-stdenv-linux/setup: line 47: !hooksSlice: unbound variable
```
