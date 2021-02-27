From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Indilib: add support for third party drivers
Date: Sat, 27 Feb 2021 20:52:20 +0000
Message-ID: <114586.c787133429@nixpkgs.nixlore.dev>
In-Reply-To: <114586@nixpkgs.nixlore.dev>
References: <114586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114586#issuecomment-787133429
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114586` at 18040bda run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built:

- indi-3rdparty <https://gist.github.com/3431ba0dce213a5f2df4714d7a0fd208>
- indi-full <https://gist.github.com/205f953a5e76c07fd29093d923f1b0a2>
- indilib <https://gist.github.com/ed8b0cfe667c871f5dabf0f5f3002257>
- kstars <https://gist.github.com/afddbe942ee1139932ac3209e58d4009>
- phd2 <https://gist.github.com/b351d76898fef9c56afa977dc130cabd>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/science/astronomy/kstars/default.nix:56:5:
```
   |
56 |     license = licenses.gpl2;
   |     ^
```
