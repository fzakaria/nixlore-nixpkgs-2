From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Tue, 06 Sep 2022 21:00:34 +0000
Message-ID: <189807.rc964162272@nixpkgs.nixlore.dev>
In-Reply-To: <189807.rc962901528@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.rc962901528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r964162272
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/uptime-kuma/.npmrc b/pkgs/servers/monitoring/uptime-kuma/.npmrc
> @@ -0,0 +1 @@
> +legacy-peer-deps=true

Yes it is required, if I delete .npmrc I get this kind of errors : request to https://registry.npmjs.org/chart.js failed: cache mode is 'only-if-cached' but no cached response is available.
We may be able to supply it via argument but I have no idea how to achieve that.
