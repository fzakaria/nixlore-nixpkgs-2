From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mastodon: update service configuration
Date: Sat, 13 Feb 2021 21:43:56 +0000
Message-ID: <113031.c778682310@nixpkgs.nixlore.dev>
In-Reply-To: <113031@nixpkgs.nixlore.dev>
References: <113031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113031#issuecomment-778682310
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin Could you elaborate on that `Fix send e-mail notifications`? What is the bug here? Which service is throwing this log message?

Also did you test, that `TRUSTED_PROXY_IP` is necessary? I'm seeing the real IP addresses on the admin interface without using that variable and I never stumbled over the address of the proxy. Where would these show up?
