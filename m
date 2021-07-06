From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: allow luks discards if swap discards are enabled
Date: Tue, 06 Jul 2021 14:03:20 +0000
Message-ID: <129408.c874788659@nixpkgs.nixlore.dev>
In-Reply-To: <129408@nixpkgs.nixlore.dev>
References: <129408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129408#issuecomment-874788659
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suppose there are no funny effects when the backing device is a file instead of a raw partition, right?

Should be fine - I tested it executing `cryptsetup plainOpen --allow-discards` on a file and it worked.
