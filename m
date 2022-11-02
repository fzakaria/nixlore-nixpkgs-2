From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networkd: reload instead of restarting
Date: Wed, 02 Nov 2022 13:49:32 +0000
Message-ID: <194811.c1300437159@nixpkgs.nixlore.dev>
In-Reply-To: <194811@nixpkgs.nixlore.dev>
References: <194811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194811#issuecomment-1300437159
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like `reload` should be enough... well it's complicated, see https://github.com/systemd/systemd/issues/6654#issuecomment-1300265872
