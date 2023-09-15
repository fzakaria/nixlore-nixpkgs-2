From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prometheus-monero-exporter: init at 0.0.2
Date: Fri, 15 Sep 2023 18:20:29 +0000
Message-ID: <255314.c1721672673@nixpkgs.nixlore.dev>
In-Reply-To: <255314@nixpkgs.nixlore.dev>
References: <255314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255314#issuecomment-1721672673
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after further testing, it seems that the current monero daemon version & this plugin aren't actually compatible(???) - some rpc methods changed and it doesn't look like this monero-exporter will ever get updated. I was unable to find an up to date replacement, so i think it's best to close; then some working package can get the `prometheus-monero-exporter` package name too :)
