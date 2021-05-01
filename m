From: "zhaofengli" <zhaofengli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] phosh: init at 0.10.2
Date: Sat, 01 May 2021 03:37:18 +0000
Message-ID: <121226.c830509873@nixpkgs.nixlore.dev>
In-Reply-To: <121226@nixpkgs.nixlore.dev>
References: <121226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121226#issuecomment-830509873
X-GitHub-Login: zhaofengli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda 

> > Besides Ephiphany, Firefox is snappier but you need [postmarketOS's userChrome.css](https://gitlab.com/postmarketOS/mobile-config-firefox/) for it to be actually usable.
> 
> We should package that for NixOS. Maybe we can package `policies.json` etc. and merge them with the `firefox` package using `symlinkJoin`?
> EDIT: We can use https://github.com/NixOS/nixpkgs/blob/master/doc/builders/packages/firefox.section.md#build-wrapped-firefox-with-extensions-and-policies but have to translate the policies to Nix.

Sure, I took a stab and made #121356.
