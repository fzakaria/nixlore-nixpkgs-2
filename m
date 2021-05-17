From: "fdidron" <fdidron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_wally-cli:_remove_unnecessary_line_(zsa/wally-c?= =?utf-8?q?li/pulls/1_has_long_been_m=E2=80=A6?=
Date: Mon, 17 May 2021 07:20:18 +0000
Message-ID: <122730.c842075430@nixpkgs.nixlore.dev>
In-Reply-To: <122730@nixpkgs.nixlore.dev>
References: <122730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122730#issuecomment-842075430
X-GitHub-Login: fdidron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, 

I'm the maintainer of wally-cli, and would love to help getting this to work.

The lint error is

./dfu.go:180:25: Sprintf call has arguments but no formatting directives

There's no Sprintf directive on line 180 https://github.com/zsa/wally-cli/blob/75e758546d0679f4ce5b562625e3de21b45561f1/dfu.go#L180

There's one on line 181, and it does have a formatting directive.

Regarding the version bump, no worries I'll tag a version once we get that linting issue sorted out.
