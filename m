From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: fix build on darwin
Date: Fri, 23 Oct 2020 14:09:13 +0000
Message-ID: <101441.c715365813@nixpkgs.nixlore.dev>
In-Reply-To: <101441@nixpkgs.nixlore.dev>
References: <101441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101441#issuecomment-715365813
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also still getting the same error with this PR.

The output is the same as https://hydra.nixos.org/build/128219205/nixlog/2 except for the patch being applied:
```
patching sources
applying patch /nix/store/sg8ilal3zr70fislb01yhbn9afpwgx6s-ignore-cc-tools-ld-warning.patch
patching file tool/darwin-cc
autoreconfPhase
```
