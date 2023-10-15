From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions: Update for GNOME 45
Date: Sun, 15 Oct 2023 07:20:12 +0000
Message-ID: <260458.c1763303653@nixpkgs.nixlore.dev>
In-Reply-To: <260458@nixpkgs.nixlore.dev>
References: <260458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260458#issuecomment-1763303653
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I'm sorry, I hadn't thought of that, and it probably should not have been merged. Depending on how long #247766 still needs, we can fix this by reverting one line back to `gnomeExtensions = lib.trivial.pipe (gnome42Extensions // gnome43Extensions // gnome44Extensions) [`, or revert the entire thing (but which would also lose the updates which resolved e.g. #259035).
