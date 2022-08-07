From: "cmars" <cmars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubebuilder: 3.5.0 -> 3.6.0
Date: Sun, 07 Aug 2022 03:10:33 +0000
Message-ID: <185246.r1064365281@nixpkgs.nixlore.dev>
In-Reply-To: <185246@nixpkgs.nixlore.dev>
References: <185246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185246#pullrequestreview-1064365281
X-GitHub-Login: cmars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looks good. QA:

```
nix shell 'github:r-ryantm/nixpkgs/auto-update/kubebuilder#kubebuilder'
export PATH=/nix/store/dimxwd54fcs6hmwjbaldzmw4kid7b7rl-kubebuilder-3.6.0/bin:$PATH
```

Can init a project, create an api, build it.

Reviewed-by: cmars <cmars@users.noreply.github.com>
