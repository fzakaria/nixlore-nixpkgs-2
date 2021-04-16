From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bluejeans: 2.19.0 -> 2.21.3
Date: Fri, 16 Apr 2021 10:51:32 +0000
Message-ID: <119599.c821091955@nixpkgs.nixlore.dev>
In-Reply-To: <119599@nixpkgs.nixlore.dev>
References: <119599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119599#issuecomment-821091955
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119599` at af2136b9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bluejeans-gui

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/networking/instant-messengers/bluejeans/default.nix:126:5:
```
    |
126 |     maintainers = with maintainers; [ ];
    |     ^
```
