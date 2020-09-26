From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] freecad: 0.18.4 -> unstable-2020-09-25
Date: Sat, 26 Sep 2020 14:04:10 +0000
Message-ID: <98845.c699499685@nixpkgs.nixlore.dev>
In-Reply-To: <98845@nixpkgs.nixlore.dev>
References: <98845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98845#issuecomment-699499685
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Fair warning, you're likely you be asked to squash these commits. The general rule is one commit per PR.

I'm not sure where you got that from.  Usually we have one commit per changed package (with a commit message like `<package name>: 1.0 -> 2.0` or `<package name>: init at 1.0` or `<package name>: <other change>`).  Commits for multiple packages should *not* be squashed together.  Please also don't include merge commits in PRs if possible.

> We may also want to have a conversation about directly tracking their master. [...]

I think there is a slight misunderstanding here.  This PR updates FreeCAD to the latest master version *as of now*.  This version will not change until we update it the next time, in a separate PR.  It will not suddenly break if new commits are pushed to the FreeCAD repository.
