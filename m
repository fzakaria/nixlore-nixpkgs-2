From: "tensor5" <tensor5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable Nextcloud notify push daemon
Date: Mon, 24 Apr 2023 12:05:23 +0000
Message-ID: <224258.c1520029394@nixpkgs.nixlore.dev>
In-Reply-To: <224258@nixpkgs.nixlore.dev>
References: <224258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224258#issuecomment-1520029394
X-GitHub-Login: tensor5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `REDIS_URL` can be set like `systemd.services.nextcloud-notify_push.environment.REDIS_URL = `.

it works, but if the Redis URL has a password it ends up in the Nix store.
