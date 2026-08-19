From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add `actions` and `filters` options to Fail2ban module
Date: Wed, 19 Aug 2026 21:19:03 +0000
Message-ID: <241321.c5348126832@nixpkgs.nixlore.dev>
In-Reply-To: <241321@nixpkgs.nixlore.dev>
References: <241321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241321#issuecomment-5348126832
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that explicit `filters` and `actions` options are still useful, since they can be used to overwrite parts of the provided filters using `.local` files.
An example use case is [not sending mail on startup and shutdown.](https://github.com/Deric-W/home_network/blob/d0043ce2e1bb716032f647a109b6720f0934d661/hosts/unimatrix-01/modules/fail2ban.nix#L26)

I will look into implementing this in the near future.
