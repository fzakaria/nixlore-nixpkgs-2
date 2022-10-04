From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Tue, 04 Oct 2022 15:52:09 +0000
Message-ID: <194310.c1267216737@nixpkgs.nixlore.dev>
In-Reply-To: <194310@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#issuecomment-1267216737
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It still wasn't working for me, but with
> 
> [snip]
> 
> I saw
> 
> [snip]
> 
> and figured out that it _does_ work if you change directory to the nixpkgs root:
> 
> [snip]

Ah, yeah it expects to be run from the root of the repo. I'll see if I can make an adjustment later when I'm at my computer again to fix that and make the script slightly more robust. Thank you for testing it!

Edit: I had a minute so I implemented some updates to it for robustness -- it should be good now when run from anywhere in the repo
