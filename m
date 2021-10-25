From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unpackFile: ignore timestamp warnings
Date: Mon, 25 Oct 2021 17:14:34 +0000
Message-ID: <137209.r788402063@nixpkgs.nixlore.dev>
In-Reply-To: <137209@nixpkgs.nixlore.dev>
References: <137209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137209#pullrequestreview-788402063
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

both work
```
nix build ".#mate.marco.src"
xz -d < result | tar xf - --warning=no-timestamp
```
```
nix build ".#streamripper.src"
tar xf result --warning=no-timestamp
```
and coreutils builds

Reviewed-by: Artturin <Artturin@users.noreply.github.com>
