From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Isabelle fails to build image with HOL-Library
Date: Sun, 11 Oct 2020 11:47:05 +0000
Message-ID: <99399.c706692704@nixpkgs.nixlore.dev>
In-Reply-To: <99399@nixpkgs.nixlore.dev>
References: <99399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99399#issuecomment-706692704
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for filing!
If I might add one nitpick; could you add a comment to the isabelle file for maintainers that isabelle depends on specific versions of (solver?) packages, and that maintainers should check with upstream before updating something?
Along with a note that this could apply to things isabelle currently doesnt have a pinned version for?
Something along the lines of what I quoted.
