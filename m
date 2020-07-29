From: "Sorixelle" <Sorixelle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NSS issue prevent apps to connect anymore
Date: Wed, 29 Jul 2020 11:33:10 +0000
Message-ID: <93955.c665611564@nixpkgs.nixlore.dev>
In-Reply-To: <93955@nixpkgs.nixlore.dev>
References: <93955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93955#issuecomment-665611564
X-GitHub-Login: Sorixelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A temp workaround for now is to chuck something like the following in an overlay to build the derivation with the older 3.44 NSS (using discord as an example here):
```
discord = super.discord.override { nss = super.nss_3_44; };
```
