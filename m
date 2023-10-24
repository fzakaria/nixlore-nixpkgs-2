From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `bootstrapFiles` should be updated periodically to avoid arcane bugs in stale binaries
Date: Tue, 24 Oct 2023 23:50:16 +0000
Message-ID: <253713.c1778240501@nixpkgs.nixlore.dev>
In-Reply-To: <253713@nixpkgs.nixlore.dev>
References: <253713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253713#issuecomment-1778240501
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I see `libgcc` failures on `ppc32` and `alpha`.

@trofi, it's not a regression if there is no test coverage for it.  Please add a test if you care about these platforms.  Nobody else has, so it stands to reason that nobody else does.  You can be the first!

You've been dredging up a sequence of increasingly-obscure platforms in order to argue for reverting a project I invested an extraordinary amount of time in.  Two of these platforms are no longer available for sale and the third of which is a multi-million-dollar mainframe.  I find it very hard to believe that you own an S390 or use a DEC Alpha on a regular basis.

Taking into account all of the above, you seem to be going out of your way to make this personal.  Please don't do that.
