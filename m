From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_error:_Package_=E2=80=98python-2.7.18.6=E2=80=99_in_cpython?= =?utf-8?q?/2.7/default.nix:341_is_marked_as_insecure,_refusing_to_evaluat?= =?utf-8?q?e.?=
Date: Thu, 08 Jun 2023 22:57:19 +0000
Message-ID: <210098.c1583561410@nixpkgs.nixlore.dev>
In-Reply-To: <210098@nixpkgs.nixlore.dev>
References: <210098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210098#issuecomment-1583561410
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think also to look for `\<python\>` (or `\<pythonFull\>`) (eg. in `environment.systemPackages`) because since https://github.com/NixOS/nixpkgs/pull/154687 it's an alias for `python-2`.
