From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kavita: init at 0.7.1.4
Date: Mon, 24 Apr 2023 02:41:29 +0000
Message-ID: <227890.r1397115478@nixpkgs.nixlore.dev>
In-Reply-To: <227890@nixpkgs.nixlore.dev>
References: <227890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227890#pullrequestreview-1397115478
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was just working on it this weekend as well.
I patched the webroot as well, can you access it correctly on localhost:5000?
It might be a problem with my configuration, but I get the following error and the page does not render.
> [Kavita] [2023-04-24 11:22:46.825 +09:00  15] [Information] Serilog.AspNetCore.RequestLoggingMiddleware HTTP GET /vendor.ef326e5fdd0e4330.js responded 404 in 1.1174 ms
[Kavita] [2023-04-24 11:22:46.825 +09:00  20] [Information] Serilog.AspNetCore.RequestLoggingMiddleware HTTP GET /scripts.59e1023c9d0c2c5d.js responded 404 in 1.1389 ms
[Kavita] [2023-04-24 11:22:46.825 +09:00  14] [Information] Serilog.AspNetCore.RequestLoggingMiddleware HTTP GET /polyfills.2e10543d68f21de9.js responded 404 in 1.1803 ms
[Kavita] [2023-04-24 11:22:46.825 +09:00  7] [Information] Serilog.AspNetCore.RequestLoggingMiddleware HTTP GET /main.a2701703b282d128.js responded 404 in 1.1109 ms
