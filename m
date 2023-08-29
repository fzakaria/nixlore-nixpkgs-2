From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gobble: init at 1.3
Date: Tue, 29 Aug 2023 15:05:44 +0000
Message-ID: <251335.c1697626981@nixpkgs.nixlore.dev>
In-Reply-To: <251335@nixpkgs.nixlore.dev>
References: <251335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251335#issuecomment-1697626981
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, I've been kinda sick, meant to look at this later but forgot.

I am sorry to hear, I hope you are getting better!

> yea that's probably not an issue.

Oh, thanks. I was not sure how it's supposed to be handled with those lables, would usually ofborg remove the blocking lable? Also what about the `internal ofborg error`? Should it be removed as well, or is this ment for ofborg devs to track down issues?
Speaking of that last check, its been in those state for more then 24hs which is not really supposed to take that long isn't it? Also I am not sure, why it is trying to run tests on `aarch64-darwin` as this package should be (at least for now) be linux only, as I have no idea if `gobble` would work at all on `darwin` in general.
