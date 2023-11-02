From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxc-container: Why is "LoadCredential=" overwritten
Date: Thu, 02 Nov 2023 17:57:00 +0000
Message-ID: <260670.c1791266705@nixpkgs.nixlore.dev>
In-Reply-To: <260670@nixpkgs.nixlore.dev>
References: <260670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260670#issuecomment-1791266705
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My solution for this is https://github.com/NixOS/nixpkgs/pull/264929
It may still be a bit until I can get a committer to review and merge my two PRs.

In development of that change I discovered our porting of the logic was incorrect, and LoadCredential should not be disabled for nested containers.
