From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptsetup: 2.1.0 -> 2.3.3
Date: Thu, 18 Jun 2020 14:05:54 +0000
Message-ID: <91017.c646041575@nixpkgs.nixlore.dev>
In-Reply-To: <91017@nixpkgs.nixlore.dev>
References: <91017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91017#issuecomment-646041575
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added 2c23cba that removes cryptsetup as a dependency of blivet since it breaks evaluation and the blivet cryptsetup support hasn't worked since nixos-19.09. cc @aszlig
