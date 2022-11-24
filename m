From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: wire up new memtest efi binary into bootloaders
Date: Thu, 24 Nov 2022 00:11:18 +0000
Message-ID: <199663.c1325789789@nixpkgs.nixlore.dev>
In-Reply-To: <199663@nixpkgs.nixlore.dev>
References: <199663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199663#issuecomment-1325789789
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this, after dropping some pcmemtest patches, not realizing there was this package selection going on in the modules.

Seems like this requires a bit of consideration
- do both accept similar types of  parameters?
- is it possible to just hang a `package` option off the end?

I probably can't work on this but would test any improvements here.
