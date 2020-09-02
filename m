From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] test-driver.py: delete VM state directory after test run
Date: Wed, 02 Sep 2020 11:49:18 +0000
Message-ID: <91046.c685679227@nixpkgs.nixlore.dev>
In-Reply-To: <91046@nixpkgs.nixlore.dev>
References: <91046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91046#issuecomment-685679227
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick response, and glad to hear you're aware of the issue.
Unfortunately, the patch doesn't seem to apply cleanly to nixpkgs master nor the version of nixpkgs I'm using, and it looks like the code has diverged enough that porting the patch is a bit of a chore. C'est la vie — I'll see if I can rebase it this week.

> ```diff
> +            self.logger.info(f"delete the VM state directory")
> ```
Not sure why the f-string, and we should definitely say either "delete*d*" (past tense, after deleting) or "delet*ing*" (present continuous, printed before deleting), rather than "delete" (imperative case, asking the user to do something).
