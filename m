From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextcloud19: init at 19.0.0
Date: Thu, 11 Jun 2020 18:09:56 +0000
Message-ID: <89427.c642847414@nixpkgs.nixlore.dev>
In-Reply-To: <89427@nixpkgs.nixlore.dev>
References: <89427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89427#issuecomment-642847414
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to reproduce the issue in a minimal NixOS container using the configs from `nixos/tests/nextcloud/basic.nix`. Unfortunately I didn't find the culprit (neither in the code nor in the issue-tracker), but @ajs124's suggestion seems reasonable and fixed the issue in my local test environment.

I assume that most of the people hosting Nextcloud somewhere else are probably restarting these services anyways and didn't notice this.
