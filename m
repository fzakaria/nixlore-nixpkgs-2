From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] phosh: init at 0.10.2
Date: Fri, 30 Apr 2021 23:12:11 +0000
Message-ID: <121226.c830449500@nixpkgs.nixlore.dev>
In-Reply-To: <121226@nixpkgs.nixlore.dev>
References: <121226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121226#issuecomment-830449500
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Besides Ephiphany, Firefox is snappier but you need [postmarketOS's userChrome.css](https://gitlab.com/postmarketOS/mobile-config-firefox/) for it to be actually usable.

We should package that for NixOS. Maybe we can package `policies.json` etc. and merge them with the `firefox` package using `symlinkJoin`?
EDIT: We can use https://github.com/NixOS/nixpkgs/blob/master/doc/builders/packages/firefox.section.md#build-wrapped-firefox-with-extensions-and-policies but have to translate the policies to Nix.
