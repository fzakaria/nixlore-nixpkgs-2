From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-workspace: fix systemd unit detection and `plasma5.runUsingSystemd`
Date: Tue, 02 Nov 2021 00:18:41 +0000
Message-ID: <144098.r794778924@nixpkgs.nixlore.dev>
In-Reply-To: <144098@nixpkgs.nixlore.dev>
References: <144098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144098#pullrequestreview-794778924
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'm running this on top of 5.23.2, and I can confirm it works: plasma services are back at their services in `systemd-cgls` and clock is back. Thank you. It'd be cool to have this upstreamed.

Reviewed-by: andrevmatos <andrevmatos@users.noreply.github.com>
