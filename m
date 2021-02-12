From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] llvm_11: patch to recognize Genode platform triples
Date: Fri, 12 Feb 2021 11:34:13 +0000
Message-ID: <112278.c778142930@nixpkgs.nixlore.dev>
In-Reply-To: <112278@nixpkgs.nixlore.dev>
References: <112278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112278#issuecomment-778142930
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shit, I pushed my staging to origin when it should have been my fork.

Thanks for the honesty and swift response! Such things can unfortunately happen very easily. But given that it wasn't a force-push and you've already reverted it everything should be fine now :)
(Btw: If you don't need to push directly to Nixpkgs you could e.g. use `git remote set-url --push origin` to set the push URL to your fork. There are also other tricks.)

> Well I can't reopen this PR now because the changes are already on staging, even if they sit ahead of a revert commit.

The commit in `ehmry:staging` needs a new ID/hash now. You could e.g. cherry-pick your original commit (9ddb9c0021ede97e981c3dee2250bbd1abc50c6f) onto the current `NixOS:staging` or revert 35e12d8343f560c7498032ab34a8729cbd6857e3 in `ehmry:staging`. Then it should work again.
