From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: editorconfig enforcement for PR is counterproductive
Date: Wed, 28 Apr 2021 16:32:39 +0000
Message-ID: <121027.c828598798@nixpkgs.nixlore.dev>
In-Reply-To: <121027@nixpkgs.nixlore.dev>
References: <121027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121027#issuecomment-828598798
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> This is the PR that caused the editorconfig check, it removed final newlines from ~200 files. Is that a nitpick?

> It's not, because it didn't waste 200 contributors' time and it was done once.

If it's not a nitpick how do we prevent similar things from being merged again?

Also those ~200 files we then edited by other people, some of who readded the removed newlines (IIRC ~50 or so of them at the time we added the check) so it isn't just something that happens "once", it's ongoing noise being added to the git history.
