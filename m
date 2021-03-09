From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sg3_utils: 1.45 -> 1.46r862
Date: Tue, 09 Mar 2021 18:00:49 +0000
Message-ID: <115545.c794240071@nixpkgs.nixlore.dev>
In-Reply-To: <115545@nixpkgs.nixlore.dev>
References: <115545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115545#issuecomment-794240071
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115545` at 5085ef3e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- gtkpod <https://gist.github.com/41a089290b901a8e8faa47ba962f4c39>
- ledmon <https://gist.github.com/251223c1cd1ac98d93d7b1638b706ac3>
- libgpod <https://gist.github.com/279c50b7e875fef96b547befbc6a4dda>
- pantheon.elementary-music <https://gist.github.com/46ffc0b21ce80f488a2a64db969c9947>
- sg3_utils <https://gist.github.com/92963a2c5f34e5e608cc65cc27b53a88>
- tgt <https://gist.github.com/09535b764733c35c96262275d776e18b>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/system/sg3_utils/default.nix:11:3:
```
   |
11 |   meta = with lib; {
   |   ^
```
