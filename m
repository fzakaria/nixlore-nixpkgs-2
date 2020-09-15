From: "adamlwgriffiths" <adamlwgriffiths@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ckb-next doesn't provide ckb-next-daemon
Date: Tue, 15 Sep 2020 12:25:56 +0000
Message-ID: <98045.c692680815@nixpkgs.nixlore.dev>
In-Reply-To: <98045@nixpkgs.nixlore.dev>
References: <98045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98045#issuecomment-692680815
X-GitHub-Login: adamlwgriffiths
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, it seems I have to install this with `hardware.ckb-next.enable = true`.
As soon as I did that, the daemon ran.
Found this out by reading through issue #64032.

I find this quite confusing. Is there a way to determine when I need to do this and when I need to just install it like a normal application?
