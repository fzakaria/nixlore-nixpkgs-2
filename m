From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some cross-compiled armv7l programs can't get stdout and stderr, causing segfaults
Date: Wed, 09 Nov 2022 01:24:08 +0000
Message-ID: <143791.c1308066731@nixpkgs.nixlore.dev>
In-Reply-To: <143791@nixpkgs.nixlore.dev>
References: <143791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143791#issuecomment-1308066731
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the patch was actually reverted recently (https://github.com/NixOS/nixpkgs/pull/194253). As of that commit, `zfs` builds and runs. (`zfs` builds fail on more recent `master` commits because of an unrelated `samba` build issue.)

@ju1m Are there any other binaries still failing for you with nixpkgs at 0deec20d46dd26e5fcfc3ce232ea2de94719d75d?
