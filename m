From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg20: drop
Date: Wed, 22 Jul 2020 07:32:36 +0000
Message-ID: <93545.c662293558@nixpkgs.nixlore.dev>
In-Reply-To: <93545@nixpkgs.nixlore.dev>
References: <93545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93545#issuecomment-662293558
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops. I should pay more attention when using git.

The patch does not apply cleanly, because the release `configure.ac` only has gnupg 2.0, whereas the patch is against one that also has 2.1. We could also patch the patch or try finding the patch that adds that and apply both, but this option seemed the most straightforward.
