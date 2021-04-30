From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon-archive: init at 1.3.1
Date: Fri, 30 Apr 2021 12:05:52 +0000
Message-ID: <116181.r649147744@nixpkgs.nixlore.dev>
In-Reply-To: <116181@nixpkgs.nixlore.dev>
References: <116181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116181#pullrequestreview-649147744
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> __main__.py: error: unrecognized arguments: --cov=mastodon

This means pytest-cov is missing. We can't send the data anywhere anyway so just remove it from setup.cfg/setup.py or similar.
https://github.com/NixOS/nixpkgs/blob/833cd36d44c5445496878c59b1393a4bf07c45d8/pkgs/development/python-modules/accuweather/default.nix#L28
