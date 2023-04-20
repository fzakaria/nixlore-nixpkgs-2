From: "astatide" <astatide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Microsoft Intune
Date: Thu, 20 Apr 2023 14:11:03 +0000
Message-ID: <221628.c1516402332@nixpkgs.nixlore.dev>
In-Reply-To: <221628@nixpkgs.nixlore.dev>
References: <221628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221628#issuecomment-1516402332
X-GitHub-Login: astatide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Thanks for doing this 👍
> > Were you able to use any of the resources I linked in the issue? Or did you have to rewrite it from scratch?
> 
> Started with your derivations which was nice to not feel like I was starting from scratch. From that it was lots of digging into the individual applications to figure out many weird issues.

As the individual who wrote the original messy derivations (which worked, more or less, at the time that I wrote them) can confirm: _lots_ of weird issues.  I think I had the nastiest set of issues with the java blob, which had a lot of hardcoded paths for various tools in them.  Hence why I relied a lot on FHS (which I didn't love but hey).

You've done a great job packaging it up proper from what I can tell!
