From: "mtesseract" <mtesseract@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kube-linter: init at 0.2.5
Date: Tue, 04 Jan 2022 11:07:03 +0000
Message-ID: <149873.c1004716864@nixpkgs.nixlore.dev>
In-Reply-To: <149873@nixpkgs.nixlore.dev>
References: <149873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149873#issuecomment-1004716864
X-GitHub-Login: mtesseract
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0x4A6F, thank you for your review.

I have separated the commits.

I have decided against naming individuals in the maintainers list, as the current solution with a team contact address for the whole team, seems to be better reflect the engineering practice of the kube-linter engineering team.

I have applied both of your suggestions, adding missing imports for `testVersion` and `kube-linter` itself at the top.
Unfortunately I was not able to test installation of kube-linter with the updated state of nixpkgs due to some build failure -- I don't know why `nix-env -f $NIXPKGS -iA kube-linter` (with `$NIXPKGS` pointing to my locally modified checkout) triggered a build of gcc(?) and why that failed with an `ld` error.

Does CI automatically verify the building of a newly added package? If not, what is the easiest way to do so locally?
Thank you!
Moritz
