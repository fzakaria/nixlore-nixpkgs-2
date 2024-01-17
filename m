From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] prometheus-snmp-exporter: 0.22.0 -> 0.25.0
Date: Wed, 17 Jan 2024 20:02:54 +0000
Message-ID: <251882.c1896599661@nixpkgs.nixlore.dev>
In-Reply-To: <251882@nixpkgs.nixlore.dev>
References: <251882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251882#issuecomment-1896599661
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I think that is part of the misunderstanding. Version 0.22.0 is currently on stable, that already depends on a more recent version than the one referenced in that commit.

See https://github.com/prometheus/snmp_exporter/blob/v0.22.0/go.sum#L45-L46
