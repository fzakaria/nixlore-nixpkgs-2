From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ensure wpa_supplicant.conf is written when userControlled and extraConfig are used
Date: Sat, 25 Jul 2020 17:10:21 +0000
Message-ID: <93813.r455297405@nixpkgs.nixlore.dev>
In-Reply-To: <93813@nixpkgs.nixlore.dev>
References: <93813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93813#pullrequestreview-455297405
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Looking good to me. This technically isn't backwards compatible for people that have no networks specified but do have `userControlled.enable` or `extraConfig` specified. But I don't think this is a big problem because these settings didn't have an effect in this case before this change.

Reviewed-by: infinisil <infinisil@users.noreply.github.com>
