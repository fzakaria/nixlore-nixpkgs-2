From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: warn users that drmSupport=false argument does nothing
Date: Sat, 07 May 2022 13:06:00 +0000
Message-ID: <171929.c1120206575@nixpkgs.nixlore.dev>
In-Reply-To: <171929@nixpkgs.nixlore.dev>
References: <171929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171929#issuecomment-1120206575
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Of course.  But you still got `libclearkey.so` in the closure, didn't you?
> 
> On mobile currently, so can't check

Please let us know when you get back to your desk and take a look.

And although it is strictly tangential to this particular PR, you'll notice that `libclearkey.so` is present in the aarch64 closures as well, which is pretty baffling since EME is supposedly not supported on aarch64 linux.
