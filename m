From: "necauqua" <necauqua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add lizelive
Date: Tue, 09 May 2023 21:20:49 +0000
Message-ID: <230954.c1540907350@nixpkgs.nixlore.dev>
In-Reply-To: <230954@nixpkgs.nixlore.dev>
References: <230954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230954#issuecomment-1540907350
X-GitHub-Login: necauqua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

'learn git' can be expanded into:
- Your initial rebase (somehow) touched 5000+ files, notifying all the maintainers of those files - it shouldn't have happened if the rebase was correct - you messed up something (significantly, it seems, oh well)
- When asked to split the commit into two it meant (and that's one of the ways of doing this in git):
    - soft-reset to parent commit
    - commit changes to maintainers and the starsector update in separate consecutive commits (following the naming convention that's used in nixpkgs)
    - force-push your branch to have those better commits in place of the one that was in that pull request
    
If the terms like "soft-reset" or "force-push" meant nothing to you - well, learn git, then come back, there's nothing wrong with that 🤷

If they do - sorry, but the impression from your words and actions was that you are not very familiar with git/GitHub, this may be a language barrier or something.

---
imo AndersonTorres is not being rude;
wegank was (a bit, bold font was too much, idk) passive-agressive, indeed

The "4 days" comment does not really mirror that you were being blocked just for not following the conventions or whatever, nixpkgs is _huge_ and thus is slow, even a perfect MR can take weeks to get merged in 🤷 

Well that's depending on how popular/maintained the package is, of course, and trust me, starsector is not one of these

Actually I think my fix for the starsector icon is still open
