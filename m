From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_make-symlinks-relative:_fix_no_such_file_or_dir?= =?utf-8?q?ectory_if_output_is_cr=E2=80=A6?=
Date: Tue, 06 Dec 2022 03:37:03 +0000
Message-ID: <204692.c1338695105@nixpkgs.nixlore.dev>
In-Reply-To: <204692@nixpkgs.nixlore.dev>
References: <204692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204692#issuecomment-1338695105
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe those builds are wrong then? Isn't it rather postBuild or postInstall or installPhase where outputs should be written? Doing that in fixup sounds wrong.

Yeah maybe but wouldn't it be better for this hook to run on symlinks added in postFixup

Afaik there have been no issues caused by this hook
