From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: use non-binary wrapper for wrapGAppsHook where appropriate
Date: Tue, 10 May 2022 11:23:42 +0000
Message-ID: <172320.c1122261738@nixpkgs.nixlore.dev>
In-Reply-To: <172320@nixpkgs.nixlore.dev>
References: <172320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172320#issuecomment-1122261738
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did build `brave`, but not `vscode` and `discord` (due to the unfree license). Still I think they should work.

From a quick grep through nixpkgs, these are indeed all derivations that use `wrapGAppsHook`and mention `NIXOS_OZONE_WL`. But there are probably other similar usages of `--add-flags`..
