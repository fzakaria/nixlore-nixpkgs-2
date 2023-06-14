From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: update `emacs2nix` and elpa-devel packages
Date: Wed, 14 Jun 2023 18:22:18 +0000
Message-ID: <237756.c1591775039@nixpkgs.nixlore.dev>
In-Reply-To: <237756@nixpkgs.nixlore.dev>
References: <237756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237756#issuecomment-1591775039
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, I have tried running `update-elpa-devel` with the old version of `emacs2nix` on Nixpkgs `master`, and I still observe the duplication, but only when I don't delete `elpa-devel-generated.nix` beforehand...wtf?

I guess it should be safe to merge this PR since the update-overlay script deletes the previous `elpa-devel-generated.nix`.
