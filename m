From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/{dcgm,prometheus.exporters.dcgm}: init
Date: Mon, 31 Jul 2023 10:50:35 +0000
Message-ID: <246253.c1658127756@nixpkgs.nixlore.dev>
In-Reply-To: <246253@nixpkgs.nixlore.dev>
References: <246253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246253#issuecomment-1658127756
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at this diagram, does `nscq` even do anything without `fabric-manager`, which I don't believe we've packaged yet?

![nvidia architecture diagram](https://docs.nvidia.com/datacenter/tesla/hgx-software-guide/graphics/hgx-a100-software.png)
