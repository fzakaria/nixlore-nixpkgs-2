From: "gytis-ivaskevicius" <gytis-ivaskevicius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "lib.getExe: Do not make assumptions about the main program"
Date: Fri, 04 Aug 2023 14:54:50 +0000
Message-ID: <247120.c1665743502@nixpkgs.nixlore.dev>
In-Reply-To: <247120@nixpkgs.nixlore.dev>
References: <247120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247120#issuecomment-1665743502
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> PRs to add meta.mainProgram to many packages have already been merged, they will hit the unstable channel soon.

May I have a link to this PR? I see only a few PRs where this was addedhttps://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+mainProgram+is%3Aclosed

I upgraded nixpkgs to master and got 6 warnings of `lib.getExe` being used, `lib.getExe` in this evaluation was used 7 times. Somehow I got a feeling that this is going to be the same ratio in other projects of mine

> Strange error messages tend to be caused by assumptions in generic code. This is one of them. Removing the assumption improved the predictability of the code and the quality of error messages at the temporary cost of some inconvenience.

As long as this is implemented more or less everywhere. I am more than happy to see this patch
