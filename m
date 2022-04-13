From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixLibtool(): replace /usr/bin/file in ./configure, add file to common-path.nix
Date: Wed, 13 Apr 2022 23:49:06 +0000
Message-ID: <168413.c1098580489@nixpkgs.nixlore.dev>
In-Reply-To: <168413@nixpkgs.nixlore.dev>
References: <168413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168413#issuecomment-1098580489
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've verified no regressions on x86_64-linux.  I *think* I fixed the darwin build failure that ofborg caught last night; we'll find out shortly.

~~I'm triple-checking that this allows the mips64 bootstrap to be built; as soon as I confirm that I will mark this "ready for review".~~ Yep, it will, as soon as the next merge of `staging-next` into `staging` brings over dfb616bf5ee342f3d13e0bd02d732d4e54ec50fb and 33772708c6d0e33f697426ba386aa0149cbcbecb.

We're good to go.
