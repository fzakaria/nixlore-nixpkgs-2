From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxd: disable systemd-oomd to avoid degraded system state
Date: Tue, 29 Nov 2022 12:50:22 +0000
Message-ID: <203591.c1330605249@nixpkgs.nixlore.dev>
In-Reply-To: <203591@nixpkgs.nixlore.dev>
References: <203591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203591#issuecomment-1330605249
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe systemd-oomd should be disabled when systemd.enableUnifiedCgroupHierarchy = false altogether
