From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite Recursion limit installing neovim
Date: Wed, 21 Apr 2021 23:46:44 +0000
Message-ID: <120096.c824435741@nixpkgs.nixlore.dev>
In-Reply-To: <120096@nixpkgs.nixlore.dev>
References: <120096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120096#issuecomment-824435741
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should file an issue on the neovim nightly overlay. Where are you adding the overlay? I recently changed it to wrap the neovim flake in contrib which may be causing issues for some (it works fine on my system fwiw)
