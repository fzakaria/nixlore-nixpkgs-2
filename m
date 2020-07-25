From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yubikey-agent: fix on darwin
Date: Sat, 25 Jul 2020 21:08:19 +0000
Message-ID: <93769.c663906307@nixpkgs.nixlore.dev>
In-Reply-To: <93769@nixpkgs.nixlore.dev>
References: <93769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93769#issuecomment-663906307
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli @rawkode I've updated this PR to pull in the latest go-piv/piv-go#75, now that that has been fixed.  This allowed me to remove the conditional.  I've tested locally on NixOS and macOS and both compile successfully.

Please re-review.
