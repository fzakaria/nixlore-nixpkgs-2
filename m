From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.builder: init
Date: Mon, 02 Jan 2023 21:39:41 +0000
Message-ID: <206951.c1369228026@nixpkgs.nixlore.dev>
In-Reply-To: <206951@nixpkgs.nixlore.dev>
References: <206951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206951#issuecomment-1369228026
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I thought it was a limitation of Nix's remote builder functionality (rather than a limitation of the VM)

I've configured `Port` in the `ssh_config` before. You may want to use the global client config, `/etc/ssh/ssh_config`, for this, or you may have to configure it for both root (the nix-daemon) and the user.
