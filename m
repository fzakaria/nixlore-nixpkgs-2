From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: 1.1.77 -> 1.1.91
Date: Wed, 06 Apr 2022 16:04:41 +0000
Message-ID: <165756.c1090443237@nixpkgs.nixlore.dev>
In-Reply-To: <165756@nixpkgs.nixlore.dev>
References: <165756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165756#issuecomment-1090443237
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmmm, I don't get that issue... Maybe I'll rebase against master and see if it comes back. Or maybe its a hardware specific issue that I won't be able to reproduce.
> 
> I do want to try one other fix but if that doesn't work we can add the previous workaround

I think it only occurs when you select the sndio audio backend in the settings, and than try to launch the app again. That's the reason I missed it when originally packaging ryujinx.

Also, do you happen to have a controller on hand? It doesn't seem to recognize mine, on master or the most recent patch. This definitly worked before, would need to do some digging (although of course that wont block this PR).
