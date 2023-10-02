From: "kevinmehall" <kevinmehall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_tippecanoe:_2.19.0_=E2=86=92_2.34.1?=
Date: Mon, 02 Oct 2023 17:37:13 +0000
Message-ID: <244824.c1743461564@nixpkgs.nixlore.dev>
In-Reply-To: <244824@nixpkgs.nixlore.dev>
References: <244824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244824#issuecomment-1743461564
X-GitHub-Login: kevinmehall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tippecanoe build is currently [failing on Hydra](https://hydra.nixos.org/build/236526818), which looks related to a recent upgrade of sqlite. The test fails the same on Tippecanoe 2.19.0 and 2.32.1 with sqlite 3.43.1, and both succeed when reverting to sqlite 3.42.0 (b8400a7134fed120c7a3d8b0b2942c06580ffcb5 and e8cc4e54ce3acd408ef566e2ac4861038e10e874). I've [reported it upstream](https://github.com/felt/tippecanoe/issues/148) because it doesn't look NixOS-specific.
