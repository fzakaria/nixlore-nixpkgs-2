From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] retroarch: add with{Assets,CoreInfo} options, libretro: unstable-2022-11-21 -> unstable-2022-12-20
Date: Wed, 21 Dec 2022 18:44:07 +0000
Message-ID: <206707.c1361871106@nixpkgs.nixlore.dev>
In-Reply-To: <206707@nixpkgs.nixlore.dev>
References: <206707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206707#issuecomment-1361871106
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What happens when the assets eventually get garbage collected on my system? Will retroarch(.cfg) be refreshed and use the latest bundled assets?

Just tested this. It seems that RetroArch will not default back to the assets directory, so the situation is kinda messy. Probably will need to patch the RetroArch code itself for it to always look at the default directory, like we already do with the core info files.

Converting the PR back to draft.
