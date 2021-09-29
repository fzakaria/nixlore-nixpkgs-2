From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] EDA tools update (yosys, symbiyosys, nextpnr)
Date: Wed, 29 Sep 2021 15:51:26 +0000
Message-ID: <139911.c930305784@nixpkgs.nixlore.dev>
In-Reply-To: <139911@nixpkgs.nixlore.dev>
References: <139911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139911#issuecomment-930305784
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently boolector is failing on aarch64. I think honestly it might be best to just remove it from the `symbiyosys` inputs for now... In the mean time I'll merge this.
