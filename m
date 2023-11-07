From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS_23.11_=E2=80=94_Feature_Freeze_&_Release_Blockers?=
Date: Tue, 07 Nov 2023 17:54:48 +0000
Message-ID: <259040.c1799345041@nixpkgs.nixlore.dev>
In-Reply-To: <259040@nixpkgs.nixlore.dev>
References: <259040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259040#issuecomment-1799345041
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure here's the correct place to bring this up, but the `sudo` module doesn't currently match the documented changes (in release notes) due to the partial revert/split in #256491.

#262790 fixes this, ~~but it's been sitting idle for the last 2 weeks with a single review and no merge.~~
Update: merged today, thanks everyone.
