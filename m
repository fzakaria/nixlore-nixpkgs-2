From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.switchboard-plug-a11y: 2.2.0 -> 2.3.0
Date: Sun, 22 Aug 2021 13:53:04 +0000
Message-ID: <135166.c903272511@nixpkgs.nixlore.dev>
In-Reply-To: <135166@nixpkgs.nixlore.dev>
References: <135166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135166#issuecomment-903272511
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135166` at 711eb0e4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- pantheon.elementary-greeter
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators

--------

Result of `nixpkgs-review pr 135166` at 711eb0e4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- pantheon.elementary-greeter
- pantheon.switchboard-plug-a11y
- pantheon.switchboard-with-plugs
- pantheon.wingpanel-applications-menu
- pantheon.wingpanel-with-indicators

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/desktops/pantheon/apps/switchboard-plugs/a11y/default.nix:29:5:
```
   |
29 |     (substituteAll {
   |     ^
```
