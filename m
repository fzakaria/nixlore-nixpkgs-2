From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsarchiver: 0.8.5 -> 0.8.6
Date: Sun, 28 Feb 2021 12:46:02 +0000
Message-ID: <114650.c787446820@nixpkgs.nixlore.dev>
In-Reply-To: <114650@nixpkgs.nixlore.dev>
References: <114650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114650#issuecomment-787446820
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114650` at c0903d97 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- fsarchiver <https://gist.github.com/df43550de3fc000e183d7ffb59ea71fc>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/archivers/fsarchiver/default.nix:40:5:
```
   |
40 |     license = licenses.lgpl2;
   |     ^
```
