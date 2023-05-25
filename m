From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Nyxt_browser_fails_to_build_on_aarch64-darwin,_`Package_?= =?utf-8?q?=E2=80=98notify-osd-0.9.34=E2=80=99_is_unsupported_on_aarch64-d?= =?utf-8?q?arwin`?=
Date: Thu, 25 May 2023 02:13:20 +0000
Message-ID: <150460.c1562161091@nixpkgs.nixlore.dev>
In-Reply-To: <150460@nixpkgs.nixlore.dev>
References: <150460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150460#issuecomment-1562161091
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing `notify-osd` is insufficient, as `webkitgtk` fails to build (and I haven't found a prior build succeeding for aarch64-darwin, perhaps I'm not searching correctly).

There are a few PRs and branches that look promising (https://github.com/NixOS/nixpkgs/pull/126101) but not building for me right now.
