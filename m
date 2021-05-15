From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/jupyter: set isSystemUser
Date: Sat, 15 May 2021 12:38:49 +0000
Message-ID: <122812.c841653083@nixpkgs.nixlore.dev>
In-Reply-To: <122812@nixpkgs.nixlore.dev>
References: <122812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122812#issuecomment-841653083
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for fixing this. I'll merge now if you want... but since you're in there already, how about switching from `users.users.<name>.createHome` to `systemd.services.<name>.serviceConfig.StateDirectory`? You get bonus points if you do!

See [my reasoning](https://github.com/NixOS/nixpkgs/pull/115332#issuecomment-792287827) on why that would be a good change.

No obligation, though. So let me know if you just want the merge now and I'm happy to oblige.
