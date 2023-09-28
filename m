From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/flakehub-push: introduce
Date: Thu, 28 Sep 2023 00:52:54 +0000
Message-ID: <257651.c1738293243@nixpkgs.nixlore.dev>
In-Reply-To: <257651@nixpkgs.nixlore.dev>
References: <257651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257651#issuecomment-1738293243
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for what it is worth, while I hope Nixpkgs will publish directly to FlakeHub we've improved the situation on our end: FlakeHub now mirrors NixOS releases within 15s of the upstream flake / channel. (Note we're not putting any load on any NixOS infrastructure.) I also took inspiration from the pubsub discussion, and we've added beta [support for webhooks](https://flakehub.com/docs#webhooks-proactive-flake-update-notifications) for any published flake.
