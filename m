From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_Add_a_warning_comment_on_commits_that_violate_h?= =?utf-8?q?ttps://github.com/NixO=E2=80=A6?=
Date: Tue, 20 Apr 2021 08:04:25 +0000
Message-ID: <119859.c823069483@nixpkgs.nixlore.dev>
In-Reply-To: <119859@nixpkgs.nixlore.dev>
References: <119859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119859#issuecomment-823069483
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm a bit sceptical whether it is good UX to automatically flag commits that are still deemed acceptable (e. g. evaluation fixes which don't benefit from going through a PR).
> 
> I think it would be good to detect these and not leave a comment (if the file doesn't parse in the parent commit but does parse in the master commit), but getting the MVP with this PR in seems like a good step.

Those can be skipped via `[skip ci]` prefix in the commit message, but we can add something else to escape it too like `[direct push]` or so. 

Either way, we'll see what kind of commits are really needed.
