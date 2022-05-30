From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_gtk3:_3.24.33-2022-03-11_=E2=86=92_3.24.34?=
Date: Mon, 30 May 2022 18:55:30 +0000
Message-ID: <173902.c1141414862@nixpkgs.nixlore.dev>
In-Reply-To: <173902@nixpkgs.nixlore.dev>
References: <173902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173902#issuecomment-1141414862
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is super weird, Linux has the same paths but uses `$out` for the last four. I would just try `s/$dev/$out/` in the file or even `/# ModulesPath/d`, since it seems to be a comment and none of those paths even exists.
