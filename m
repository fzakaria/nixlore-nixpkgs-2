From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Emacs deps info
Date: Wed, 26 Apr 2023 20:09:29 +0000
Message-ID: <226870.c1523985432@nixpkgs.nixlore.dev>
In-Reply-To: <226870@nixpkgs.nixlore.dev>
References: <226870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226870#issuecomment-1523985432
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Without this pr, I can see the info manual of elisp packages, such as dash, in Emacs. So this PR solves the issue that command line tools like info cannot find elisp package info manuals, right? Could you make the motivation of this PR more clear?

I just wanted to access the info manuals from Emacs. It didn't seem to work so I fixed it with this PR which makes emacs' package info manuals accessible to the whole system.

My main problem was in my own setup and your comment forced me to have another look. Thank you very much @jian-lin!

I don't care about this PR anymore and I'm fine closing it if no one cares about having emacs' packages info manual accessible from outside of Emacs. If someone does, I'm happy to apply @SuperSandro2000's feedback.

What do you think @SuperSandro2000 and @jian-lin?
