From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amarok: 2020-06-12 -> 2.9.71
Date: Mon, 15 Mar 2021 14:33:23 +0000
Message-ID: <116413.c799468579@nixpkgs.nixlore.dev>
In-Reply-To: <116413@nixpkgs.nixlore.dev>
References: <116413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116413#issuecomment-799468579
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116413` at a561f9b7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- amarok <https://gist.github.com/27ce812b3206de3c9ba40552cf76fe54> (amarok-kf5)

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/amarok/default.nix:33:5:
```
   |
33 |     license = licenses.gpl2;
   |     ^
```
