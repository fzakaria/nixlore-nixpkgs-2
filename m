From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pulseeffects: 4.8.4 -> 5.0.0, pulseeffects-legacy: init at 4.8.4
Date: Tue, 09 Feb 2021 22:35:18 +0000
Message-ID: <112591.c776290448@nixpkgs.nixlore.dev>
In-Reply-To: <112591@nixpkgs.nixlore.dev>
References: <112591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112591#issuecomment-776290448
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112591` at f979af82 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- pulseeffects <https://gist.github.com/eb49b59eefaf4b2eed0a8f66f50b24c0>
- pulseeffects-legacy <https://gist.github.com/550a42092fde3667c6a22ae491f9623a>

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/pulseeffects-legacy/default.nix:110:5:
```
    |
110 |     license = licenses.gpl3;
    |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/pulseeffects/default.nix:110:5:
```
    |
110 |     license = licenses.gpl3;
    |     ^
```
