From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: use redis.servers
Date: Sat, 26 Feb 2022 14:49:33 +0000
Message-ID: <160913.c1052156046@nixpkgs.nixlore.dev>
In-Reply-To: <160913@nixpkgs.nixlore.dev>
References: <160913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160913#issuecomment-1052156046
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But there is such a possibility

Yeah, but not on NixOS. See also pretty much every other web app packaged in NixOS. It's just not common to allow for multiple instances and it would require huge changes to the Mastodon module to accomplish this.

If someone wants to run multiple Mastodon instances on NixOS, I'd recommend to run individual containers per instance.

Edit: Also please let's get back to topic. If multiple instances are important to you, you should open an extra issue.
