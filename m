From: "GoldsteinE" <GoldsteinE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/clickhouse: add package option
Date: Tue, 14 Sep 2021 11:50:20 +0000
Message-ID: <137176.c919076012@nixpkgs.nixlore.dev>
In-Reply-To: <137176@nixpkgs.nixlore.dev>
References: <137176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137176#issuecomment-919076012
X-GitHub-Login: GoldsteinE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overlay would probably be sufficient. I kinda dislike the idea that any usage of this module (and also `plausible`) _requires_ user to define a global overlay. IMO `.package` simplifies the default workflow here.
