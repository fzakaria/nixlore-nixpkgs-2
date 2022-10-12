From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 28.0.3 (additional to 27.x)
Date: Wed, 12 Oct 2022 09:55:48 +0000
Message-ID: <194578.c1275903395@nixpkgs.nixlore.dev>
In-Reply-To: <194578@nixpkgs.nixlore.dev>
References: <194578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194578#issuecomment-1275903395
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great to see a new OBS coming in. :+1:  Can you rebase this PR? Otherwise, the build runs into:

```
❯ nix-build -A pkgs.obs-studio
error: Function called without required argument "librist" at /home/julian/src/own/nixpkgs/pkgs/applications/video/obs-studio/default.nix:40, did you mean "librest", "libXtst" or "libast"?
```
