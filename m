From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socket_wrapper: 1.2.5 -> 1.3.2
Date: Tue, 09 Mar 2021 16:58:11 +0000
Message-ID: <115567.c794161645@nixpkgs.nixlore.dev>
In-Reply-To: <115567@nixpkgs.nixlore.dev>
References: <115567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115567#issuecomment-794161645
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115567` at 700293c5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- socket_wrapper <https://gist.github.com/a55c3ab40696106da3f82a9abd38e375>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/socket_wrapper/default.nix:13:3:
```
   |
13 |   meta = with lib; {
   |   ^
```
