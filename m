From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging] python3Packages.virtualenv: don't add fish as a checkInput
Date: Tue, 02 Mar 2021 06:36:35 +0000
Message-ID: <114809.c788655472@nixpkgs.nixlore.dev>
In-Reply-To: <114809@nixpkgs.nixlore.dev>
References: <114809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114809#issuecomment-788655472
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh -- I have this based against `staging` currently, but would it be acceptable to put it into `staging-next`?

With this PR merged into `staging-next`, I could just ask the author of https://github.com/NixOS/nixpkgs/pull/113932 to rebase on `master` after the next `staging-next` merge to bring down the number of rebuilds to an acceptable number (so as to bypass a `staging` cycle).

If not, I could just rebase https://github.com/NixOS/nixpkgs/pull/113932 onto `staging`.

Please let me know what's preferable.
