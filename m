From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome:_Package_all_the_Gnome_extensions_?= =?utf-8?q?=E2=80=A6_again=3F!?=
Date: Thu, 20 May 2021 15:57:53 +0000
Message-ID: <118232.c845244345@nixpkgs.nixlore.dev>
In-Reply-To: <118232@nixpkgs.nixlore.dev>
References: <118232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118232#issuecomment-845244345
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I've had a look at `generate_extension_versions` again and I can understand your troubles with that function. The typing is rather loose and it uses Python's weird comprehension syntax. I think I managed to improve it by creating more type aliases and maybe adding more comments and example input/output data will help too.

But I won't push these changes right now, because I wouldn't want to accidentally cause a regression in the code just before the merge window closes. All changes and improvements that are not a merge blocker will have go in a future pull request.
