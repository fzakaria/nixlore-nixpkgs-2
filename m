From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bcachefs: unstable-2022-01-12 -> unstable-2022-03-09
Date: Sun, 13 Mar 2022 19:48:11 +0000
Message-ID: <163433.c1066169644@nixpkgs.nixlore.dev>
In-Reply-To: <163433@nixpkgs.nixlore.dev>
References: <163433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163433#issuecomment-1066169644
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. I was waiting to update it myself for the encryption fix, I didn't realize it's already been done.
I would still wait another week or two though and then update to latest, there's a bunch of snapshot related fixes being done so we should ideally wait for that to smooth out.
Also, could you add a commit removing chiiruno and replacing it with me please? I am Chiiruno and was planning to do so whenever I did another PR updating this.
Also thank you so much for fixing the encryption part of the test, I had no idea we even _could_ fix it on our end.

> Changes look good
> 
> I don't fully understand the need for keyctl. @Chiiruno can you have a look?
> 
> Not tested. Waiting for ofborg build and test.
> 
> @JJJollyjim thanks for the contribution!

I believe keyctl is for this command: ``"keyctl link @u @s",``@https://github.com/NixOS/nixpkgs/pull/163433/files#diff-c85d7eb461bd1a5c0ae27b7d0335981e57f2a0f6f2d078d60a4c1e6f1c394110R23
