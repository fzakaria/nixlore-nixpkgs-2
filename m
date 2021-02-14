From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freenect: 0.6.1 -> 0.6.2
Date: Sun, 14 Feb 2021 01:44:10 +0000
Message-ID: <113072.c778706656@nixpkgs.nixlore.dev>
In-Reply-To: <113072@nixpkgs.nixlore.dev>
References: <113072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113072#issuecomment-778706656
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113072` at ce6cea9f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- freenect <https://gist.github.com/1e172ed26da7bca5a5a42f418dd1144a>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/freenect/default.nix:25:5:
```
   |
25 |     license = with lib.licenses; [ gpl2 asl20 ];
   |     ^
```
