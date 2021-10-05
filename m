From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: Half-Life: Seg-fault
Date: Tue, 05 Oct 2021 00:04:15 +0000
Message-ID: <136352.c933947851@nixpkgs.nixlore.dev>
In-Reply-To: <136352@nixpkgs.nixlore.dev>
References: <136352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136352#issuecomment-933947851
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this issue. I can just install Half-Life in steam and start it.

Use `programs.steam.enable = true;` to have 32-bit libraries installed.

I'm running NixOS built from master.
