From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx: lua can't run with the current hardening
Date: Thu, 07 Oct 2021 04:05:31 +0000
Message-ID: <140655.c937425912@nixpkgs.nixlore.dev>
In-Reply-To: <140655@nixpkgs.nixlore.dev>
References: <140655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140655#issuecomment-937425912
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `systemd.services.nginx.serviceConfig.MemoryDenyWriteExecute = lib.mkForce false;`

It works, thank you!

> If that works then the openresty package needs to advertise that need

Can `allowMemoryWriteExecute = true` be added to the openresty package or does the package need to advertise the need in the documentation?
