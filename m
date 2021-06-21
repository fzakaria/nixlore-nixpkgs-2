From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTest: Force system.nixos.revision constant
Date: Mon, 21 Jun 2021 07:49:24 +0000
Message-ID: <127628.c864809389@nixpkgs.nixlore.dev>
In-Reply-To: <127628@nixpkgs.nixlore.dev>
References: <127628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127628#issuecomment-864809389
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with the change, but the wording of the commit should be improved.

 - Prefixes like `fixup! ` or `f ` are typically used as a reminder what to do when cleaning up commit history with `git rebase`. For me, it is equivalent to `WIP`, so none of these prefixes should make it into master.
 - The commit title doesn't describe the change
 - The commit message does not explain why it is a good idea. Not everyone has a lot of experience with the module system, so please make your inferences about option value priority explicit by adding one or two sentences.
