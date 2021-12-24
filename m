From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: remove error for invalid node names
Date: Fri, 24 Dec 2021 21:50:41 +0000
Message-ID: <151470.c1000937324@nixpkgs.nixlore.dev>
In-Reply-To: <151470@nixpkgs.nixlore.dev>
References: <151470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151470#issuecomment-1000937324
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error message is the result of the discussion here:

https://github.com/NixOS/nixpkgs/pull/126713#pullrequestreview-743708481

but you seem to reference the same pr for the commit that fixes it.

How do the `config.networking.hostName`, `config.system.name`, node attribute name and python identifier relate now? Have these been documented properly?
