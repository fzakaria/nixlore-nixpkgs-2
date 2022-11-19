From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.tide: init at 5.5.1
Date: Sat, 19 Nov 2022 15:19:59 +0000
Message-ID: <201646.c1320906783@nixpkgs.nixlore.dev>
In-Reply-To: <201646@nixpkgs.nixlore.dev>
References: <201646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201646#issuecomment-1320906783
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for investigating!
I confirm that it works with `wrapFish` with the procedure you gave.

Quoting Jocelyn Thode (2022-11-19 15:10:01)
> As this issue realistically only happens when using `wrapFish` I'm not
> sure I should patch something during the `installPhase` what do you
> think?

Since it works fine when added to the environment, and since I don't
think that prompts are set using `wrapFish` outside of testing, it
doesn't seem worth the trouble patching this.

You can still add a comment in the package's definition with the
specific testing instructions for future reviews.
