From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] discord: add openasar option
Date: Thu, 30 Jun 2022 21:20:50 +0000
Message-ID: <178507.c1171690607@nixpkgs.nixlore.dev>
In-Reply-To: <178507@nixpkgs.nixlore.dev>
References: <178507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178507#issuecomment-1171690607
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, `~/.config/discord` was (still is) empty. I use DiscordCanary + [powercord](https://github.com/LavaDesu/powercord-overlay/) usually.

I was able to reproduce your issue by deleting my `~/.config/discord`.

**EDIT**: I've [issued a support ticket in their discord server](https://discord.com/channels/756146058320674998/992181553922842865) but I think I'll have to enforce unzip in the path anyway.

**EDIT2**: Hardcoding unzip seems to work, I've added the fix to https://github.com/NixOS/nixpkgs/pull/179808
