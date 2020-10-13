From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rm .github/workflows/pending-*
Date: Tue, 13 Oct 2020 10:18:49 +0000
Message-ID: <100269.c707642791@nixpkgs.nixlore.dev>
In-Reply-To: <100269@nixpkgs.nixlore.dev>
References: <100269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100269#issuecomment-707642791
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > They are needed for the editorconfig check.
> 
> I would suggest removing it too. It affects a tiny fraction of pull requests, I would not be surprised if there is only a single digit number of people who actually consume this check. It makes no sense to me to keep it in the UI.

The editorconfig check is important.  Before it we had lots of trailing spaces.  And if you had an editorconfig-aware editor, then it would automatically strip them.  I've made several PRs with unrelated (accidental) whitespace changes in `all-packages.nix` for this reason.

Maybe the editorconfig check should be a different actions workflow though.
