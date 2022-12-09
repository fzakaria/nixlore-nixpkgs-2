From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_make-symlinks-relative:_fix_no_such_file_or_dir?= =?utf-8?q?ectory_if_output_is_cr=E2=80=A6?=
Date: Fri, 09 Dec 2022 11:19:28 +0000
Message-ID: <204692.c1344182873@nixpkgs.nixlore.dev>
In-Reply-To: <204692@nixpkgs.nixlore.dev>
References: <204692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204692#issuecomment-1344182873
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe those builds are wrong then? Isn't it rather postBuild or postInstall or installPhase where outputs should be written? Doing that in fixup sounds wrong.
> 
> Then we should at least error out in such scenarios instead of silently continuing.

Feel free. I'll yield on this issue. You seem to know what you are doing.

Don't mention me in this PR again. Thanks.
