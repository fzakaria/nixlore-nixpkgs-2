From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot enable Nextcloud notify push daemon
Date: Mon, 24 Apr 2023 11:21:47 +0000
Message-ID: <224258.c1519951438@nixpkgs.nixlore.dev>
In-Reply-To: <224258@nixpkgs.nixlore.dev>
References: <224258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224258#issuecomment-1519951438
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`REDIS_URL` can be set like `systemd.services.nextcloud-notify_push.environment.REDIS_URL = `.

Maybe we should transition away from putting a function into the nextcloud config and just modify the file in the setup service.
