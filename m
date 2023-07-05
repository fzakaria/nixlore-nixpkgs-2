From: "vtuan10" <vtuan10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: klipper-firmware not working due to missing board-link directory
Date: Wed, 05 Jul 2023 12:01:27 +0000
Message-ID: <241413.c1621619001@nixpkgs.nixlore.dev>
In-Reply-To: <241413@nixpkgs.nixlore.dev>
References: <241413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241413#issuecomment-1621619001
X-GitHub-Login: vtuan10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for quickly trying it out. 
I'm unsure whether the flashing issue will ever be fixed in `klipper`, but I don't think it makes much sense to create any elaborate workarounds for this particular board in `klipper-flash`.

Regarding the missing files: 
@lovesegfault Should we revert this change? I don't have much knowledge about the various flashing tools which require more than the binaries and if those would fail anyway at a later stage like in this case.
