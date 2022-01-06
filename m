From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bookstack: fix setup service
Date: Thu, 06 Jan 2022 20:09:17 +0000
Message-ID: <153706.r846022180@nixpkgs.nixlore.dev>
In-Reply-To: <153706@nixpkgs.nixlore.dev>
References: <153706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153706#pullrequestreview-846022180
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

These `artisan` commands are technically optional and this won't be a breaking change :+1:
Users could add these commands back to `systemd.services.bookstack-setup.script` if desired.

Reviewed-by: aanderse <aanderse@users.noreply.github.com>
