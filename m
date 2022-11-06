From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lightdm is writing config files to /
Date: Sun, 06 Nov 2022 18:56:05 +0000
Message-ID: <187963.c1304868898@nixpkgs.nixlore.dev>
In-Reply-To: <187963@nixpkgs.nixlore.dev>
References: <187963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187963#issuecomment-1304868898
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also observed these files, tracked down the problem and prepared a pull-request that -- hopefully -- fixes the issue: https://github.com/NixOS/nixpkgs/pull/199881 . I came to the conclusion that it is best to entirely remove the code that creates those file.  However, I feel a bit unconfident about my solution, so it would be good to have it tested by more users.  If you can spare the time, please have a look at my draft pull request, maybe try my solution, and feel free to report back or even drop a review.  Thanks a lot!
