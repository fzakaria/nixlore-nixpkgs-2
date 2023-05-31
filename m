From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.virtual=5Fdom:_0.15.0_=E2=86=92_0?= =?utf-8?q?.15.1?=
Date: Wed, 31 May 2023 08:51:12 +0000
Message-ID: <234049.c1569771199@nixpkgs.nixlore.dev>
In-Reply-To: <234049@nixpkgs.nixlore.dev>
References: <234049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234049#issuecomment-1569771199
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was getting weird output when building with 4.14, I have however not had the time to investigate it further

The output I was getting is:
`bad JSON log message from builder: [json.exception.parse_error.101] parse error at line 1, column 50: syntax error while parsing value - invalid literal; last read: '"installPhase" }p'; expected end of input`
But it seems unrelated, so this should be good to go
