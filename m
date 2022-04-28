From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kalibrate-rtl: unstable-2013-12-14 -> unstable-2022-02-02
Date: Thu, 28 Apr 2022 04:24:27 +0000
Message-ID: <170703.c1111730025@nixpkgs.nixlore.dev>
In-Reply-To: <170703@nixpkgs.nixlore.dev>
References: <170703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170703#issuecomment-1111730025
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package actually builds `x86_64-linux` with sandboxing enabled and I can run the command successfully with `--help` option, but for some reason it `nixpkgs-review` fails. It looks though that the failure is on my computer as it tries to download source code, it complains it can't write it. So the above comment can be ignored.
