From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pipewire: error in systemd logs since pactl is missing
Date: Tue, 29 Mar 2022 11:10:15 +0000
Message-ID: <166215.c1081736325@nixpkgs.nixlore.dev>
In-Reply-To: <166215@nixpkgs.nixlore.dev>
References: <166215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166215#issuecomment-1081736325
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

well, I tried to fix it by patching `pactl` in the pipewire-pulse json but that didn't work:

```
error: the string '/nix/store/hnglzs0hflr64hw9c8qs9k5vl17dqc9y-pipewire-pulse.conf.json' is not allowed to refer to a store path (such as '!out!/nix/store/zk8flfp5rjd0jk0rfay8qfps3d3f35kc-pipewire-pulse.conf.json.drv')

```
