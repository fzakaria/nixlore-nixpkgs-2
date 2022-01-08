From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kubernetes: actually set containerd to use systemd cgroups
Date: Sat, 08 Jan 2022 05:35:11 +0000
Message-ID: <151410.c1007890581@nixpkgs.nixlore.dev>
In-Reply-To: <151410@nixpkgs.nixlore.dev>
References: <151410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151410#issuecomment-1007890581
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, `ofborg` fails and `hydra` seems to have dropped the kubernetes tests entirely a few days ago...

Broken by 7e28421e1704c95c056f2b2e7fc27a7569182e0f. Fixed in https://github.com/NixOS/nixpkgs/commit/635376d3af33ce8fa6a3d3f0974dcde53be44520, https://github.com/NixOS/nixpkgs/commit/2d356a19690de6bd20f89ffbc36135b7c3c36da5.
