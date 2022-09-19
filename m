From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Mon, 19 Sep 2022 07:48:29 +0000
Message-ID: <189807.rc973953337@nixpkgs.nixlore.dev>
In-Reply-To: <189807.rc962901528@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.rc962901528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r973953337
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/uptime-kuma/.npmrc b/pkgs/servers/monitoring/uptime-kuma/.npmrc
> @@ -0,0 +1 @@
> +legacy-peer-deps=true

@SuperSandro2000 I've added an update script. Sorry I wasn't clear earlier, the .npmrc file is required for building the package, not for the update script.
