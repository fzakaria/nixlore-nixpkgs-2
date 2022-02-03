From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.11] collectd: disable xen plugin after xen was marked as insecure.
Date: Thu, 03 Feb 2022 20:33:38 +0000
Message-ID: <157292.c1029376511@nixpkgs.nixlore.dev>
In-Reply-To: <157292@nixpkgs.nixlore.dev>
References: <157292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157292#issuecomment-1029376511
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed a new version that only disables xen from the default list of plugins, so that one can reenable it easily.

@GrahamcOfBorg tests collectd
