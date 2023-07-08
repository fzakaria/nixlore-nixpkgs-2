From: "Alanazane" <Alanazane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_libgudev:_237_=E2=86=92_238?=
Date: Sat, 08 Jul 2023 21:40:34 +0000
Message-ID: <241939.c1627509220@nixpkgs.nixlore.dev>
In-Reply-To: <241939@nixpkgs.nixlore.dev>
References: <241939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241939#issuecomment-1627509220
X-GitHub-Login: Alanazane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After Arch updated to 238 Steam is failing to launch for some users, this was found to not be a libgudev issue but a Steam one. Figured it might be worth noting here just in case Steam doesn't fix the issue before this is set to land.
However I was unable to reproduce the bug after rebuilding with this branch, so it may not effect users NixOS regardless :)

Steam issue for the bug here: https://github.com/ValveSoftware/steam-for-linux/issues/9805
