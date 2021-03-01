From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megasync: 4.3.5.0 -> 4.4.0.0
Date: Mon, 01 Mar 2021 20:07:46 +0000
Message-ID: <114776.c788235257@nixpkgs.nixlore.dev>
In-Reply-To: <114776@nixpkgs.nixlore.dev>
References: <114776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114776#issuecomment-788235257
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114776` at d41b0ba8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- megasync <https://gist.github.com/23f640135594ce8d1b13178c7265ef04>

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/misc/megasync/default.nix:10:3:
```
   |
10 | , fetchpatch
   |   ^
```
