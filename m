From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: 2.0.27 -> 2.0.28
Date: Thu, 18 Feb 2021 12:04:34 +0000
Message-ID: <113582.c781296389@nixpkgs.nixlore.dev>
In-Reply-To: <113582@nixpkgs.nixlore.dev>
References: <113582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113582#issuecomment-781296389
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113582` at 9b9f3ef3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- miniflux <https://gist.github.com/e0f6125b27711c912a6526e32cf2e7ea>

  1 suggestion:

- error: no-flags-array <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md>

`buildFlagsArray` is only intended to be used in Bash, not as a Nix attribute.

Near pkgs/servers/miniflux/default.nix:25:3:
```
   |
25 |   buildFlagsArray = ''
   |   ^
```
