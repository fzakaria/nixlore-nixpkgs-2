From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Minecraft client no longer works on NixOS
Date: Tue, 20 Jun 2023 15:48:08 +0000
Message-ID: <179323.c1599056040@nixpkgs.nixlore.dev>
In-Reply-To: <179323@nixpkgs.nixlore.dev>
References: <179323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179323#issuecomment-1599056040
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the package probably should be marked out of date (or equivilant) untill the version of the launcher in the package can be updated to the latest version, since in its current state it just crashes when launching the game.

I'll try an updated version of this on my local system, if it works I'll send a PR to update the same. (I doubt the fix would be as easy as this as is evident from earlier comments in this issue). Besides, there are 2 things you can mark in a package for this scenario: [`broken`](https://nixos.org/manual/nixpkgs/stable/#var-meta-broken) or [`badPlatforms`](https://nixos.org/manual/nixpkgs/stable/#var-meta-badPlatforms).

>  (also to me it looks like the only blocking issue here is the requirement of nixpkgs to have reliable builds, and not any technical issue (can someone clarify?))

Untrue, to the best of my knowledge; the requirement also includes basic functionality of the build working correctly (as is evident from [this PR template checkbox requirement](https://nixos.org/manual/nixpkgs/stable/#submitting-changes-tested-execution).
