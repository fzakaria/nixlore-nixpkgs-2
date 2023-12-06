From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Requiring `hostname` to be a single domain label is fairly heavy handed for some networks
Date: Wed, 06 Dec 2023 17:33:01 +0000
Message-ID: <94011.c1843353109@nixpkgs.nixlore.dev>
In-Reply-To: <94011@nixpkgs.nixlore.dev>
References: <94011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94011#issuecomment-1843353109
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also note that `boot.kernel.sysctl."kernel.hostname"` is not a workaround at all. As then it means you'll have a _transient_ hostname. Which will be overriden immediately by DHCP once the network is up.

NixOS should allow setting a static hostname with FQDN.
