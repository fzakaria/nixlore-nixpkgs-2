From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: init at 0.2.0
Date: Thu, 10 Dec 2020 22:01:14 +0000
Message-ID: <106546.c742827309@nixpkgs.nixlore.dev>
In-Reply-To: <106546@nixpkgs.nixlore.dev>
References: <106546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106546#issuecomment-742827309
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So if I understand correctly the binary itself during normal use doesn't require it but it's the module which starts the daemon that then points to the cni-plugins dir?

In this case with `nerdctl` I belive it needs the cni-plugins itself regardless of whether containerd is using them so adding it via the wrapper looks like the right choice
