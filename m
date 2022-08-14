From: "lorenz" <lorenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_upower:_0.99.17_=E2=86=92_0.99.19?=
Date: Sun, 14 Aug 2022 20:13:24 +0000
Message-ID: <177033.c1214441573@nixpkgs.nixlore.dev>
In-Reply-To: <177033@nixpkgs.nixlore.dev>
References: <177033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177033#issuecomment-1214441573
X-GitHub-Login: lorenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we backport this to 22.05? In 0.99.18 there is an important change regarding upower's polling behavior which fixes an up to 120 second delay displaying the correct battery state. Risk should be low as the API hasn't changed and we don't need to pull in the big refactor in 1.90.
