From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.switchboard-plug-network: 2.3.2 -> 2.3.3
Date: Tue, 09 Mar 2021 18:07:49 +0000
Message-ID: <115571.c794248477@nixpkgs.nixlore.dev>
In-Reply-To: <115571@nixpkgs.nixlore.dev>
References: <115571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115571#issuecomment-794248477
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115571` at a8cacadd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built:

- pantheon.elementary-greeter <https://gist.github.com/4f7c571dc88e3faf5801532ba0a75c1a>
- pantheon.switchboard-plug-network <https://gist.github.com/9abd5efd1457089f3e62401633996bf9>
- pantheon.switchboard-with-plugs <https://gist.github.com/be034484b04d7485a88fc1825fbd829a>
- pantheon.wingpanel-applications-menu <https://gist.github.com/3d1e28045a76cb40c97befc45eca5004>
- pantheon.wingpanel-with-indicators <https://gist.github.com/7613772a79239c9923b1d3364056c6da>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/desktops/pantheon/apps/switchboard-plugs/network/default.nix:53:5:
```
   |
53 |     (substituteAll {
   |     ^
```
