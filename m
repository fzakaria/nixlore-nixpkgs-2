From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] micropro: init at 0.4
Date: Thu, 11 Jun 2020 23:56:25 +0000
Message-ID: <89689.c642987566@nixpkgs.nixlore.dev>
In-Reply-To: <89689@nixpkgs.nixlore.dev>
References: <89689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89689#issuecomment-642987566
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've split up the package in stable and unstable

Why both? Wouldn't just stable be good enough?

> moved to using leaveDotGit so that the package can be build as intended

That's probably not a very good idea, because of #8567 (Also, pretty sure `fetchFromGitLab` has a similar flag). From local testing i noticed the testing isn't required, couldn't we just drop it? (Assuming that's why you want to keep `.git`)

> Thank you for your help and feedback so far!

Glad it's helpful :) Apologies about inconsistencies and such, I'm quite a beginner at this 😅

Also, looks like you forgot to push.
