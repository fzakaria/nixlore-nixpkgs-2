From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Sun, 11 Sep 2022 15:48:13 +0000
Message-ID: <189807.rc967849440@nixpkgs.nixlore.dev>
In-Reply-To: <189807.rc962901528@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.rc962901528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r967849440
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/uptime-kuma/.npmrc b/pkgs/servers/monitoring/uptime-kuma/.npmrc
> @@ -0,0 +1 @@
> +legacy-peer-deps=true

> We may be able to supply it via argument but I have no idea how to achieve that.

We need a custom update script anyway so we should supply it there.
