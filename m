From: "rtimush" <rtimush@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protofetch: init at 0.0.28
Date: Fri, 21 Jul 2023 21:05:23 +0000
Message-ID: <243792.c1646238909@nixpkgs.nixlore.dev>
In-Reply-To: <243792@nixpkgs.nixlore.dev>
References: <243792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243792#issuecomment-1646238909
X-GitHub-Login: rtimush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking (and also for nix-init, didn't know about it)!
- `OPENSSL_NO_VENDOR` shouldn't be necessary — it disables vendoring if it's enabled with a cargo feature flag, but it is not.
- `zlib` — not sure about this, but I guess it won't hurt, added.
Also updated the code to use fetchCrate instead of fetchFromGitHub.
