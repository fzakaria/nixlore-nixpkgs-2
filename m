From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snd: 21.1 -> 21.7
Date: Tue, 14 Sep 2021 09:06:53 +0000
Message-ID: <137760.c918961246@nixpkgs.nixlore.dev>
In-Reply-To: <137760@nixpkgs.nixlore.dev>
References: <137760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137760#issuecomment-918961246
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137760` at e0c20557 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- snd

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/audio/snd/default.nix:28:5:
```
   |
28 |     maintainers = with maintainers; [ ];
   |     ^
```
