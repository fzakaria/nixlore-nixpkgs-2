From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_harfbuzz:_3.3.2_=E2=86=92_5.0.1?=
Date: Tue, 26 Jul 2022 20:14:05 +0000
Message-ID: <182616.c1195933040@nixpkgs.nixlore.dev>
In-Reply-To: <182616@nixpkgs.nixlore.dev>
References: <182616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182616#issuecomment-1195933040
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently bitmap fonts are broken with HarfBuzz 5.0.1, fix has been commited as https://github.com/harfbuzz/harfbuzz/commit/1ac21246a751031823179377c3eef7ed3d4d5686, but no release as of yet. See also https://github.com/harfbuzz/harfbuzz/issues/3755.
