From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/jellyfin: Fix NVENC, NVDEC acceleration
Date: Thu, 10 Mar 2022 19:59:18 +0000
Message-ID: <163491.c1064450408@nixpkgs.nixlore.dev>
In-Reply-To: <163491@nixpkgs.nixlore.dev>
References: <163491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163491#issuecomment-1064450408
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your feedback @D4Delta!

Strangely, this PR works fine for me. I would proceed with removing `PrivateDevices` so in this way we'll not have to whitelist devices as we go.
