From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: use cfg.package in systemPackages to avoid confusion
Date: Thu, 09 Jun 2022 20:39:56 +0000
Message-ID: <177048.c1151599454@nixpkgs.nixlore.dev>
In-Reply-To: <177048@nixpkgs.nixlore.dev>
References: <177048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177048#issuecomment-1151599454
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What is/was your issue?

I need to downgrade to systemd 249 to get systemctl status to work in WSL and libfido is still compiled against systemd 250 which confused me.
