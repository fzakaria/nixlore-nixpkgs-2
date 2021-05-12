From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd-filter-rspamd: init at 0.1.7
Date: Wed, 12 May 2021 20:56:48 +0000
Message-ID: <122403.c840091315@nixpkgs.nixlore.dev>
In-Reply-To: <122403@nixpkgs.nixlore.dev>
References: <122403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122403#issuecomment-840091315
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks interesting, thank you! Do you think you could add a test based on `nixos/tests/opensmtpd.nix` (feel free to copy/paste it into another file), so that it is easy to check that this package keeps working and being compatible with opensmtpd as time pass?

(And then add it to `nixos/tests/all-tests.nix` and to the `passthru.tests` attribute of the derivation you added so it gets automatically tested by our infrastructure)
