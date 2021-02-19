From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dasel: 1.13.0 -> 1.13.1
Date: Fri, 19 Feb 2021 04:04:58 +0000
Message-ID: <113667.c781801012@nixpkgs.nixlore.dev>
In-Reply-To: <113667@nixpkgs.nixlore.dev>
References: <113667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113667#issuecomment-781801012
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113667` at f6f9f79e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- dasel <https://gist.github.com/30b91c4ee61765788e3c9f3b8ee277d6>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/applications/misc/dasel/default.nix:19:3:
```
   |
19 |   buildFlagsArray = ''
   |   ^
```
