From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.py-synologydsm-api: init at 1.0.2
Date: Wed, 20 Oct 2021 14:16:36 +0000
Message-ID: <142359.r784555940@nixpkgs.nixlore.dev>
In-Reply-To: <142359@nixpkgs.nixlore.dev>
References: <142359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142359#pullrequestreview-784555940
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use the [source](https://github.com/hacf-fr/synologydsm-api/releases/tag/v1.0.2) from GitHub which contains the tests.

Home Assistant is [testing](https://github.com/home-assistant/core/tree/2021.10.6/tests/components/synology_dsm) the integration. Please enable the testing in [`componentTests`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/home-assistant/default.nix#L206).
