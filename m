From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.20 -> 1.22
Date: Sun, 12 Dec 2021 00:52:44 +0000
Message-ID: <150167.c991812970@nixpkgs.nixlore.dev>
In-Reply-To: <150167@nixpkgs.nixlore.dev>
References: <150167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150167#issuecomment-991812970
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cherry-picked to master, this builds `mutt` on macos 10.15 successfully (which actually covers an awful lot of packages as dependencies)

On nixos x86_64 I got as far as it building firefox and stopped, but covered a lot of ground before that - including llvm. (who knew mutt had a build-time dep on firefox?)
