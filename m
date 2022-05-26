From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: Avoid manual page conflicts with bcc
Date: Thu, 26 May 2022 12:36:49 +0000
Message-ID: <174654.c1138532287@nixpkgs.nixlore.dev>
In-Reply-To: <174654@nixpkgs.nixlore.dev>
References: <174654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174654#issuecomment-1138532287
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hmm it's unfortunate that the files have the same name but it's different man pages.

Thanks for this hit with the clue stick, I should've checked more than just names.

> I'd rather rename bpftrace manpages to xxx.bt.8 in bpftrace (as bcc tools have no extension suffix) -- if that's good with you I can ping upstream to do that there as well.

I did exactly that: https://github.com/iovisor/bpftrace/pull/2242
