From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pynac: 0.7.27 -> 0.7.29
Date: Fri, 16 Jul 2021 22:27:20 +0000
Message-ID: <130404.c881750985@nixpkgs.nixlore.dev>
In-Reply-To: <130404@nixpkgs.nixlore.dev>
References: <130404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130404#issuecomment-881750985
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130404` at d53eae31 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- sage
- sageWithDoc

  1 package built successfully:

- pynac

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/science/math/pynac/default.nix:45:5:
```
   |
45 |     license = licenses.gpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 130404` at 183071d2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pynac
