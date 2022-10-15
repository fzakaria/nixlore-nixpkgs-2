From: "pakaca" <pakaca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshrss: init at 1.20.0, tests and module
Date: Sat, 15 Oct 2022 22:51:06 +0000
Message-ID: <190172.c1279846384@nixpkgs.nixlore.dev>
In-Reply-To: <190172@nixpkgs.nixlore.dev>
References: <190172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190172#issuecomment-1279846384
X-GitHub-Login: pakaca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The greader API is not working for me. Mobile apps and newsboat fail to connect to it. Other things apart from the API seem ok.

In the myserver.xxx/api page it shows the API address as myserver.xxx/api/api/greader.php (with /api/ repeated), and reports the configuration test as FAIL. Going manually to myserver/xxx/api/greader.php ghough reports "OK". 

It might very well be just my ignorant self setting it up wrongly. I enabled the service, set `baseUrl`, `virtualHost`, `defaultUser` and `passwordFile`, and also added services.nginx.virtualHosts."myserver.xxx".enableACME and forceSSL.
