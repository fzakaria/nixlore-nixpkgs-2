From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deck: init at 1.22.0
Date: Mon, 12 Jun 2023 13:55:37 +0000
Message-ID: <236839.r1474990073@nixpkgs.nixlore.dev>
In-Reply-To: <236839@nixpkgs.nixlore.dev>
References: <236839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236839#pullrequestreview-1474990073
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I think you miss an entry in `all-packages.nix` so that when we do `nix build .#deck` it should work.
