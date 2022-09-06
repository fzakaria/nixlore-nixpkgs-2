From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uptime-kuma: init package and module
Date: Tue, 06 Sep 2022 21:02:06 +0000
Message-ID: <189807.rc964163413@nixpkgs.nixlore.dev>
In-Reply-To: <189807.rc962898876@nixpkgs.nixlore.dev>
References: <189807@nixpkgs.nixlore.dev> <189807.rc962898876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189807#discussion_r964163413
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/uptime-kuma/pingbinarypath.patch b/pkgs/servers/monitoring/uptime-kuma/pingbinarypath.patch
> @@ -0,0 +1,25 @@
> [...]
> +--- a/server/ping-lite.js
> ++++ b/server/ping-lite.js
> +@@ -32,7 +32,7 @@ function Ping(host, options) {
> +         this._regmatch = /[><=]([0-9.]+?)ms/;
> +
> +     } else if (util.LIN) {
> +-        this._bin = "/bin/ping";
> ++        this._bin = "@iputils@/bin/ping";

Ok, done
