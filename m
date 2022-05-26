From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: Avoid manual page conflicts with bcc
Date: Thu, 26 May 2022 08:12:11 +0000
Message-ID: <174654.c1138281580@nixpkgs.nixlore.dev>
In-Reply-To: <174654@nixpkgs.nixlore.dev>
References: <174654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174654#issuecomment-1138281580
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm it's unfortunate that the files have the same name but it's different man pages.

I'd rather rename bpftrace manpages to xxx.bt.8 in bpftrace (as bcc tools have no extension suffix) -- if that's good with you I can ping upstream to do that there as well.
