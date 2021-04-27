From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] iSCSI HA storage cluster/SAN: drbd, pacemaker, corosync, iSCSI LIO
Date: Tue, 27 Apr 2021 17:06:53 +0000
Message-ID: <119904.c827767590@nixpkgs.nixlore.dev>
In-Reply-To: <119904@nixpkgs.nixlore.dev>
References: <119904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119904#issuecomment-827767590
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One problem I ran into, the OCF files

I've resolved the issue with OCF files by building drbd and pacemaker twice. Once to extract the OCF files and once with all the combined OCF files from a derivation called `ocf-resource-agents`. It is no longer necessary to put files at `/usr/lib/ocf`.
