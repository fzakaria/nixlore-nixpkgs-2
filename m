From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/prometheus-ipmi-exporter: allow AF_UNIX address family
Date: Mon, 31 Jul 2023 11:56:48 +0000
Message-ID: <233659.r1554598595@nixpkgs.nixlore.dev>
In-Reply-To: <233659@nixpkgs.nixlore.dev>
References: <233659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233659#pullrequestreview-1554598595
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Just to have this documented: even though the address families `AF_INET*` are duplicated by this in the resulting service section, I think this is fine because it doesn't cause any issues. However, if anywhere I think it should be fixed at the exporter module level where the default families are added, which is definitely out of scope here.

Thanks for the fix :+1:

Reviewed-by: WilliButz <WilliButz@users.noreply.github.com>
