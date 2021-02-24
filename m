From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaru-theme: 20.10.1 -> 20.10.6.1
Date: Wed, 24 Feb 2021 22:59:44 +0000
Message-ID: <114289.c785442660@nixpkgs.nixlore.dev>
In-Reply-To: <114289@nixpkgs.nixlore.dev>
References: <114289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114289#issuecomment-785442660
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114289` at 4a6e488c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- yaru-theme <https://gist.github.com/7c18b2b852f70f1549b937092d84a98d>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/data/themes/yaru/default.nix:28:5:
```
   |
28 |     license = with licenses; [ cc-by-sa-40 gpl3 ];
   |     ^
```
