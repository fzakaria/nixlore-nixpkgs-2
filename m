From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fixup awsebcli: update botocore to match nixpkgs
Date: Tue, 09 Aug 2022 11:45:36 +0000
Message-ID: <185768.c1209274585@nixpkgs.nixlore.dev>
In-Reply-To: <185768@nixpkgs.nixlore.dev>
References: <185768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185768#issuecomment-1209274585
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We will have to repeat this dance more often if you pin versions so strict.
> 
> Also the commit message does not match the contributing guidelines.

@mweinelt thank you looking at this, I know you are overwhelmed  with PRs

- fixing version requirements this strict was deliberate choice done by me, so that I test each version bump, I've mentioned this in PR https://github.com/NixOS/nixpkgs/pull/181906 that you cherry-picked into python-updates
- apologies, i have never read contributing guidelines, i just roughly followed what I saw from other PRs I will adjust accordingly once I read the guidelines

Also if you can suggest better workflow for me to keep awsebcli uptodate and working, i am happy to hear any suggestions. So far I am just following master/staging/python-updates.

otherwise, thank you and good time of day to you
