From: "linyinfeng" <linyinfeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/godns: init
Date: Mon, 04 Apr 2022 02:58:47 +0000
Message-ID: <167060.c1087057449@nixpkgs.nixlore.dev>
In-Reply-To: <167060@nixpkgs.nixlore.dev>
References: <167060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167060#issuecomment-1087057449
X-GitHub-Login: linyinfeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Due to the problem that one godns service can either only works on IPv4 records or only works on IPv6 records, it will be very useful to allow multiple godns services to work at the same time.

The current module is ok because we can use `containers.<name>....` to create multiple containers running godns. But it will be more complex to configure.

Is it better to support multiple godns services directly? Like this <https://github.com/linyinfeng/nixpkgs/commit/668de30ac7a22f24195a868e07b5e5e2e7400855>.
