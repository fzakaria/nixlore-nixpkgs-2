From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rssguard: 3.8.4 -> 3.9.0
Date: Thu, 25 Feb 2021 16:50:54 +0000
Message-ID: <114372.c786045397@nixpkgs.nixlore.dev>
In-Reply-To: <114372@nixpkgs.nixlore.dev>
References: <114372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114372#issuecomment-786045397
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114372` at 2a361c66 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- rssguard <https://gist.github.com/a325800ccf9a8b3edcb298782ea58ad2>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/feedreaders/rssguard/default.nix:26:5:
```
   |
26 |     license = licenses.gpl3;
   |     ^
```
