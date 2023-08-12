From: "AkechiShiro" <AkechiShiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_azure-cli:_2.50.0_=E2=86=92_2.51.0?=
Date: Sat, 12 Aug 2023 22:33:50 +0000
Message-ID: <248187.c1676128122@nixpkgs.nixlore.dev>
In-Reply-To: <248187@nixpkgs.nixlore.dev>
References: <248187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248187#issuecomment-1676128122
X-GitHub-Login: AkechiShiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer, rebase was redone on latest master, the conflict was coming from this : https://github.com/NixOS/nixpkgs/commit/591ccfe5b9bd6d9747c264a1aa5d324bc1cdc7dd#diff-00fd8f6e452e9a956cb6679ac2194bcdbac39442bd3670235fb6cd8b96dd3790L5-R7

I fixed it by just keeping the change that was originally made.

I added some more meta attributes as well, I think it's all good to be merged now, if anything else is needed feel free to let me know.
