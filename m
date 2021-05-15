From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd-filter-rspamd: init at 0.1.7
Date: Sat, 15 May 2021 19:51:13 +0000
Message-ID: <122823.r660384778@nixpkgs.nixlore.dev>
In-Reply-To: <122823@nixpkgs.nixlore.dev>
References: <122823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122823#pullrequestreview-660384778
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks interesting, thank you! Do you think you could add a test based on nixos/tests/opensmtpd.nix (feel free to copy/paste it into another file, it should just be a matter of copy-pasting, adding the required configuration lines and adding a grep in the check-it-works script), so that it is easy to check that this package keeps working and being compatible with opensmtpd as time pass?

(And then add it to nixos/tests/all-tests.nix and to the passthru.tests attribute of the derivation you added so it gets automatically tested by our infrastructure)

(Just FYI, there was https://github.com/NixOS/nixpkgs/pull/122403 aiming at the same thing, but it looks like the author there doesn't want to commit to maintaining this package, so it would probably be better to merge your version :))
