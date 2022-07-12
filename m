From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_x86=5F64-darwin:_fix_packages_that_won?= =?utf-8?q?=E2=80=99t_build?=
Date: Tue, 12 Jul 2022 20:50:39 +0000
Message-ID: <180931.c1182489000@nixpkgs.nixlore.dev>
In-Reply-To: <180931@nixpkgs.nixlore.dev>
References: <180931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180931#issuecomment-1182489000
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve got an updated reflecting the changes requested here plus also discussed on Matrix. I’m waiting for it to build successfully before pushing. It now uses a clang built in the 11.0 SDK stdenv instead of one from the 10.12 SDK with overrides.
