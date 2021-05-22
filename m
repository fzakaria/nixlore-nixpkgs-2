From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Translation missing from certain Cinnamon components
Date: Sat, 22 May 2021 17:59:34 +0000
Message-ID: <121307.c846443176@nixpkgs.nixlore.dev>
In-Reply-To: <121307@nixpkgs.nixlore.dev>
References: <121307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121307#issuecomment-846443176
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@svavs nixOS is very bold on things being configured through configuration.nix, like `i18n.defaultLocale`. I'm not sure if it is a problem when mintlocale sets the locale for just a specific user, but changing the system locale should only be possible through configuration.nix.
