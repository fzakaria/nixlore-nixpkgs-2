From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnaural: reinit at 20110606
Date: Wed, 26 May 2021 18:30:57 +0000
Message-ID: <124522.c849021000@nixpkgs.nixlore.dev>
In-Reply-To: <124522@nixpkgs.nixlore.dev>
References: <124522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124522#issuecomment-849021000
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124522` at 63e44ae3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gnaural

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/gnaural/default.nix:31:5:
```
   |
31 |     license = with licenses; [ gpl2 ];
   |     ^
```
