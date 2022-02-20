From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Enforce" better commit messages for Nixpkgs
Date: Sun, 20 Feb 2022 18:19:07 +0000
Message-ID: <160745.c1046293498@nixpkgs.nixlore.dev>
In-Reply-To: <160745@nixpkgs.nixlore.dev>
References: <160745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160745#issuecomment-1046293498
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We might also want to explicitly mention that the commit messages for non-trivial changes should have a body that explains what, why, and how.

Yes! This is what I hope to find in a commit message, particularly if it comes up from a `git bisect`.
Most of the time the message is very brief and the bulk of the explanation is in the pull request. This is not a good practice because that information can be lost forever, for example if the author deletes their comments or github bans the account (it has happened at least once in Nixpkgs).

PS: I'm also a fan of commit message [tales](https://github.com/NixOS/nixpkgs/commit/9be052921004f45a34af2e7a42bd88078b480502), hope to see some more.
