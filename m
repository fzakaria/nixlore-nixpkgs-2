From: "liketechnik" <liketechnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: influxdb service (collectd) broken due to unsupported xen versions
Date: Mon, 31 Jan 2022 16:53:54 +0000
Message-ID: <157543.c1025991679@nixpkgs.nixlore.dev>
In-Reply-To: <157543@nixpkgs.nixlore.dev>
References: <157543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157543#issuecomment-1025991679
X-GitHub-Login: liketechnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forgot to mention: I was impacted by this due to my use of influxdb, *the breakage itself lies in the collectd package*, which depends on xen for some plugin.
