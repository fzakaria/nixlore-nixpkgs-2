From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: init at 0.2.0
Date: Fri, 11 Dec 2020 08:43:21 +0000
Message-ID: <106546.c743058292@nixpkgs.nixlore.dev>
In-Reply-To: <106546@nixpkgs.nixlore.dev>
References: <106546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106546#issuecomment-743058292
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So if I understand correctly the binary itself during normal use doesn't require it but it's the module which starts the daemon that then points to the cni-plugins dir?

Neither will work at all without the module or the user doing manual setup. Besides `cni-plugins` they require config files hardcoded to `etc/containers`.
