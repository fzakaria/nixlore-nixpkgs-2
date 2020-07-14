From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmt: Open enableShared option
Date: Tue, 14 Jul 2020 15:05:09 +0000
Message-ID: <93101.c658233905@nixpkgs.nixlore.dev>
In-Reply-To: <93101@nixpkgs.nixlore.dev>
References: <93101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93101#issuecomment-658233905
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Does merely adding the enabledShared attribute, (without adding say a --enable-shared configure flag) does the job? I never ran into that..
>
> Good question, now i'm wondering if i messed up my analysis (and my checks...)
> I'll check.

Indeed, that does not seem to make any difference (aside triggering a new build).
That'd explain the closure size being the same.

I read back properly this definition, there is "-DBUILD_SHARED_LIBS=ON" in
there now. It's very much what i need.

So that diff is irrelevant! Cool, thanks and sorry for the noise.

And yeah, i should have realized adding that option flag alone was a bit
strange... ¯\_(ツ)_/¯

Now, i don't really get why it makes a difference in [1] though but meh

[1] https://github.com/ardumont/mypkgs/blob/master/default.nix#L8-L10

Thanks
