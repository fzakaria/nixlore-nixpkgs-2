From: "scvalex" <scvalex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbd: add nbd service and test
Date: Tue, 08 Mar 2022 00:51:49 +0000
Message-ID: <163009.c1061294286@nixpkgs.nixlore.dev>
In-Reply-To: <163009@nixpkgs.nixlore.dev>
References: <163009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163009#issuecomment-1061294286
X-GitHub-Login: scvalex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we were making changes to the options, I also added `services.nbd.server.extraOptions` and `services.nbd.server.exports.<name>.extraOptions` to allow configuring other options.  The default values are what I thought was reasonable (i.e. don't allow listing of exports, and support flushing the disks).

Still todo: hardening the systemd service.
