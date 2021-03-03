From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] denemo: 2.4.0 -> 2.5.0
Date: Wed, 03 Mar 2021 09:18:05 +0000
Message-ID: <114962.c789565455@nixpkgs.nixlore.dev>
In-Reply-To: <114962@nixpkgs.nixlore.dev>
References: <114962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114962#issuecomment-789565455
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114962` at 098f7587 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- denemo <https://gist.github.com/fee9d869e326bf7ec0b6a948fd7d6f59>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/denemo/default.nix:37:5:
```
   |
37 |     license = licenses.gpl3;
   |     ^
```
