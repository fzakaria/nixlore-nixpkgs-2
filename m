From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ssh: add variant to not set ForwardX11
Date: Fri, 15 Dec 2023 00:45:38 +0000
Message-ID: <253147.r1782966562@nixpkgs.nixlore.dev>
In-Reply-To: <253147@nixpkgs.nixlore.dev>
References: <253147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253147#pullrequestreview-1782966562
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change looks sane to me, haven't tested though.

> I have it in my user config and it can't be anywhere in the system wide config because then I can't set it based on host.

I do not share this issue. `~/.ssh/config` is loaded before `/etc/ssh/ssh_config` according to `ssh -vvvvvvv`
