From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_Add_a_warning_comment_on_commits_that_violate_h?= =?utf-8?q?ttps://github.com/NixO=E2=80=A6?=
Date: Mon, 19 Apr 2021 12:35:02 +0000
Message-ID: <119859.c822431598@nixpkgs.nixlore.dev>
In-Reply-To: <119859@nixpkgs.nixlore.dev>
References: <119859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119859#issuecomment-822431598
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit sceptical whether it is good UX to automatically flag commits that are still deemed acceptable (e. g. evaluation fixes which don't benefit from going through a PR).

I think it would be good to detect these and not leave a comment (if the file doesn't parse in the parent commit but does parse in the master commit), but getting the MVP with this PR in seems like a good step.
