From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: using mesa iris I get the error "kernel to old"
Date: Fri, 04 Sep 2020 14:49:04 +0000
Message-ID: <97103.c687194479@nixpkgs.nixlore.dev>
In-Reply-To: <97103@nixpkgs.nixlore.dev>
References: <97103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97103#issuecomment-687194479
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am running unstable.

Then you should remove the config changes from the wiki.

> Should I try to retrieve the error message then?

Of course. Without an exact string I don't even know where the message comes from.

> How do I see if I am using iris?

`i915` is the kernel driver/module. The Mesa user-space driver is more difficult to determine (LIBGL_DEBUG=verbose, strace, etc. - there should be enough online guides).
