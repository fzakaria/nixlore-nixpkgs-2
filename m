From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Sun, 01 Oct 2023 15:25:07 +0000
Message-ID: <257473.c1742114713@nixpkgs.nixlore.dev>
In-Reply-To: <257473@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#issuecomment-1742114713
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DerGuteMoritz thanks, just 2 things I noticed: 
- Is there a reason for  `let babashka-unwrapped = buildGraalvmNativeImage {...} in babashka-unwrapped ` instead of just ` buildGraalvmNativeImage {...}`?
- You use babashka itself in the update script (which I like :-) ), in that case, I just want to mention that maybe be could replace more bash with babashka (If that makes sense to you, I didn't look in too much detail to the new update script yet)

Thanks again, I'll review it in more details in the upcoming days

UPDATE:

> Maybe we should just rewrite the whole update script in babashka

I really like the idea :+1:
