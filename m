From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/amd.sev: add `hardware.cpu.amd.sevGuest` option
Date: Fri, 11 Aug 2023 17:31:15 +0000
Message-ID: <248372.c1675142819@nixpkgs.nixlore.dev>
In-Reply-To: <248372@nixpkgs.nixlore.dev>
References: <248372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248372#issuecomment-1675142819
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As the question might arise: Systemd won't add rules for `/dev/sev-guest` like they did for `/dev/sgx_enclave`: https://github.com/systemd/systemd/pull/15593#issuecomment-1209029167
