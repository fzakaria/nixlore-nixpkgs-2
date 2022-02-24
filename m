From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce `types.raw`
Date: Thu, 24 Feb 2022 11:52:20 +0000
Message-ID: <160489.c1049782109@nixpkgs.nixlore.dev>
In-Reply-To: <160489@nixpkgs.nixlore.dev>
References: <160489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160489#issuecomment-1049782109
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a general rule, `utils` is the name for the place people create to put the stuff they don't know where to put. `config.lib` is only slightly better.

The systemd logic can move into importable modules instead, after https://github.com/NixOS/nixpkgs/pull/156533
