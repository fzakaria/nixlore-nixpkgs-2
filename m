From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.graphql=5Fppx:_1.0.1_=E2=86=92_1.?= =?utf-8?q?2.0?=
Date: Sun, 18 Jul 2021 17:34:05 +0000
Message-ID: <130475.c882092121@nixpkgs.nixlore.dev>
In-Reply-To: <130475@nixpkgs.nixlore.dev>
References: <130475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130475#issuecomment-882092121
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>This error disappears after this upgrade but the ppx also seems to be ignored.

It is not ignored. It's just that the API of the generated modules has changed. So my conclusion is that this PR fixes the problem introduced in 92a1b57bb14d48311df9c1b98a60cd4e0b8408dc. But I will need more time to adapt my project to the new API.
