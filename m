From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: fix audio when linking with ffmpeg-4.4
Date: Thu, 27 May 2021 03:06:30 +0000
Message-ID: <124563.c849282823@nixpkgs.nixlore.dev>
In-Reply-To: <124563@nixpkgs.nixlore.dev>
References: <124563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124563#issuecomment-849282823
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124563` at a404eb2a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- handbrake

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/video/handbrake/default.nix:152:5:
```
    |
152 |     license = licenses.gpl2;
    |     ^
```
