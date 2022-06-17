From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nextcloud: Expose more config.php options via Nix module
Date: Fri, 17 Jun 2022 07:03:05 +0000
Message-ID: <171220.c1158560519@nixpkgs.nixlore.dev>
In-Reply-To: <171220@nixpkgs.nixlore.dev>
References: <171220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171220#issuecomment-1158560519
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse is probably right, this would blow up the code even more and as I said, to correctly implement that you'd have to patch nextcloud.
If people want to do that anyways, it should be done via #118093. However I think that using the UI (or perhaps terraform with a suitable provider) is the better choice for this kind of state management.
