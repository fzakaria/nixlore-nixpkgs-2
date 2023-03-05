From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_[staging]_ffmpeg:_ffmpeg=5F4_=E2=86=92_ffmpeg?= =?utf-8?q?=5F5?=
Date: Sun, 05 Mar 2023 11:47:41 +0000
Message-ID: <218309.c1455067928@nixpkgs.nixlore.dev>
In-Reply-To: <218309@nixpkgs.nixlore.dev>
References: <218309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218309#issuecomment-1455067928
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot I still had some TODOs and unfortunately I lost my scratch buffer to a restart. It was only a few packages and I'm running nixpkgs-review on my tree to find them again and do some final QA. One was `haskellPackages.ffmpeg-light` which we'll need to somehow get on ffmpeg_4 and another was sonic-pi which doesn't compile on my machine but doesn't directly depend on ffmepg in any way?

I can no longer effectively review changes done now on staging; too many rebuilds. I'm not sure we really need a hydra jobset for this anymore though.
