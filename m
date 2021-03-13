From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] armadillo: 10.2.2 -> 10.3.0
Date: Sat, 13 Mar 2021 19:38:05 +0000
Message-ID: <116240.c798773580@nixpkgs.nixlore.dev>
In-Reply-To: <116240@nixpkgs.nixlore.dev>
References: <116240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116240#issuecomment-798773580
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116240` at 8081dcf8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- gnss-sdr

  1 package built successfully:

- armadillo <https://gist.github.com/7c853defab5cb85993ca0860c97805b4>

  1 suggestion:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/armadillo/default.nix:20:15:
```
   |
20 |   patches = [ ./use-unix-config-on-OS-X.patch ];
   |               ^
```
