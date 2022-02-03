From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.11] collectd: disable xen plugin after xen was marked as insecure.
Date: Thu, 03 Feb 2022 04:59:16 +0000
Message-ID: <157292.r871365098@nixpkgs.nixlore.dev>
In-Reply-To: <157292@nixpkgs.nixlore.dev>
References: <157292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157292#pullrequestreview-871365098
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm eager to see this merged since it's currently causing nixos-upgrade to fail on one of my machines. I tried enabling only the plugins I used, but the build failed and I didn't investigate too much further.

Removing the `xencpu` from the list of plugins that are known makes it slightly harder for someone who relies on this plugin to build collectd with xencpu support (nixpkgs won't automatically provide the dependency). I'm personally ok with this, since xen isn't as relevant as it once was, but I'm lightly concerned that we're breaking someone's workflow.

Reviewed-by: thefloweringash <thefloweringash@users.noreply.github.com>
