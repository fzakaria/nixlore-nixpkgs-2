From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail: 3.17.8 -> 4.0.0
Date: Sat, 10 Jul 2021 11:25:40 +0000
Message-ID: <129833.c877621822@nixpkgs.nixlore.dev>
In-Reply-To: <129833@nixpkgs.nixlore.dev>
References: <129833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129833#issuecomment-877621822
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!

I think that the right approach to aliasing would be to rename claws-mail-gtk3 to claws-mail and add an alias claws-mail-gtk3 = claws-mail, since users are expected to prefer the names from all-packages.nix to the names from aliases.nix.

I have email accounts at different providers, and unfortunately this update breaks automatic authentication with one of them, namely Yandex (authentication fails with invalid credentials error). I am going to investigate this, but a workaround is to select plaintext authentication on the receiving tab of the account settings.
