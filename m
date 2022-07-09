From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linuxPackages: unbreak new kernels on 32-bit platforms
Date: Sat, 09 Jul 2022 07:56:38 +0000
Message-ID: <178256.c1179499409@nixpkgs.nixlore.dev>
In-Reply-To: <178256@nixpkgs.nixlore.dev>
References: <178256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178256#issuecomment-1179499409
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

misuzu wrote on Fri, Jul 08, 2022 at 11:26:54PM -0700:
> I'm not a kernel specialist, but that's probably involves some kind of
> mailing list? I'm simply want my systems to be not stuck on 5.10 and
> since it's disabled on other distributions, it seems that no one cares
> about this feature on 32-bit kernels.

Yes, just send a mail to dwarves@vger.kernel.org and probably
bpf@vger.kernel.org in cc asking if it's a known bug and if someone is
working on it.

I'm not asking you to fix it, just reporting the problem with a little
bit of information (e.g. in what environment it happens) goes a long
way; the developpers probably just haven't used a 32bit machine in a
while...

I guess I can send the mail if you don't want to, but it's a bit odd if
it comes from someone who can't reproduce it -- from the looks of what's
said on discourse it doesn't happen with cross build and need a native
environment so I'd need to setup a 32bit VM or something first...
