From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rstudio-server: Initial commit for rstudio-server and associated wrapper
Date: Thu, 23 Dec 2021 23:04:31 +0000
Message-ID: <95831.c1000556376@nixpkgs.nixlore.dev>
In-Reply-To: <95831@nixpkgs.nixlore.dev>
References: <95831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95831#issuecomment-1000556376
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also might want to default `www-address=127.0.0.1` in `/etc/rstudio/rserver.conf`, disallowing remote login by default.  (I prefer to create an SSH tunnel rather than to run rstudio-server on the network.)
