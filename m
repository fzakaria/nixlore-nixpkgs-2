From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] homeassistant: 0.111.4 -> 0.112.3
Date: Thu, 02 Jul 2020 04:31:19 +0000
Message-ID: <91958.c652774935@nixpkgs.nixlore.dev>
In-Reply-To: <91958@nixpkgs.nixlore.dev>
References: <91958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91958#issuecomment-652774935
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess they expect `ssdp` to be loaded through `default_config`, which depends on it. Did you configure `default_config`? @colemickens
