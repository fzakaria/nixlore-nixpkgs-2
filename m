From: "Zhen-hao" <Zhen-hao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: possible bug in jitsi-meet (missing countries-enGB.json file)
Date: Sat, 22 May 2021 09:43:49 +0000
Message-ID: <123903.c846383262@nixpkgs.nixlore.dev>
In-Reply-To: <123903@nixpkgs.nixlore.dev>
References: <123903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123903#issuecomment-846383262
X-GitHub-Login: Zhen-hao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems the Nginx error is not consistent. Here are some other ones:

```
2021/05/22 11:36:48 [error] 16287#16287: *366 open() "/nix/store/fjrfsh3cl9klg1ri3r768prkkyyjkf5a-jitsi-meet-1.0.4628/static/base.html" failed (2: No such file or directory), client: $client_public_ip, server: jitsi.mydomain.com, request: "GET /static/offline.html HTTP/2.0", subrequest: "/static/base.html", host: "jitsi.mydomain.com", referrer: "https://jitsi.mydomain.com/pwa-worker.js"
	
2021/05/22 11:36:48 [error] 16287#16287: *366 open() "/nix/store/fjrfsh3cl9klg1ri3r768prkkyyjkf5a-jitsi-meet-1.0.4628/static/title.html" failed (2: No such file or directory), client: $client_public_ip, server: jitsi.mydomain.com, request: "GET /static/offline.html HTTP/2.0", subrequest: "/static/title.html", host: "jitsi.mydomain.com", referrer: "https://jitsi.mydomain.com/pwa-worker.js"

2021/05/22 11:36:48 [error] 16287#16287: *366 open() "/nix/store/fjrfsh3cl9klg1ri3r768prkkyyjkf5a-jitsi-meet-1.0.4628/static/head.html" failed (2: No such file or directory), client: $client_public_ip, server: jitsi.mydomain.com, request: "GET /static/offline.html HTTP/2.0", subrequest: "/static/head.html", host: "jitsi.mydomain.com", referrer: "https://jitsi.mydomain.com/pwa-worker.js"

```
