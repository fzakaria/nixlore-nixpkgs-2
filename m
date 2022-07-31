From: "iwanb" <iwanb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: spot: doesn't remember user credentials
Date: Sun, 31 Jul 2022 15:23:12 +0000
Message-ID: <184195.c1200445795@nixpkgs.nixlore.dev>
In-Reply-To: <184195@nixpkgs.nixlore.dev>
References: <184195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184195#issuecomment-1200445795
X-GitHub-Login: iwanb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You likely need to configure a keyring, gnome has Gnome Keyring, KDE has Kwallet. Spot uses this API:

https://docs.rs/secret-service/latest/secret_service/

https://specifications.freedesktop.org/secret-service/latest/
