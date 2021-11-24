From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-rebuild: log output to systemd journal
Date: Wed, 24 Nov 2021 16:51:58 +0000
Message-ID: <147272.c978054779@nixpkgs.nixlore.dev>
In-Reply-To: <147272@nixpkgs.nixlore.dev>
References: <147272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147272#issuecomment-978054779
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be sufficient to log the output of the activation script?
That keeps failed builds etc out of the system log, which is good because those don't affect the system anyway.
What happens when `nixos-rebuild build` or `nixos-rebuild switch` run as user?
