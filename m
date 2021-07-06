From: "nessdoor" <nessdoor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/swap: allow luks discards if swap discards are enabled
Date: Tue, 06 Jul 2021 13:40:36 +0000
Message-ID: <129408.c874769929@nixpkgs.nixlore.dev>
In-Reply-To: <129408@nixpkgs.nixlore.dev>
References: <129408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129408#issuecomment-874769929
X-GitHub-Login: nessdoor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds reasonable to me, and the change is rather small.

I suppose there are no funny effects when the backing device is a file instead of a raw partition, right? I remember something along the lines of "in reality, a swap file is not really used like a file, but as a reserved offset + size area inside another partition", so I guess the operations are sent directly to the underlying device?

Sorry for the vagueness, but I can't recollect the details and I haven't used encrypted drives in a long time...
