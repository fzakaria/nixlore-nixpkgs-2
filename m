From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Draft: nixos/jellyfin: use upstream jellyfin unit
Date: Thu, 09 Dec 2021 02:44:00 +0000
Message-ID: <149715.c989454149@nixpkgs.nixlore.dev>
In-Reply-To: <149715@nixpkgs.nixlore.dev>
References: <149715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149715#issuecomment-989454149
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can drop `systemd.services.jellyfin.description` because it is included in the upstream unit.
