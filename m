From: "Mephist0phel3s" <Mephist0phel3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: krisp module doesn't load
Date: Sun, 12 Jan 2025 17:39:27 +0000
Message-ID: <195512.c2585846081@nixpkgs.nixlore.dev>
In-Reply-To: <195512@nixpkgs.nixlore.dev>
References: <195512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195512#issuecomment-2585846081
X-GitHub-Login: Mephist0phel3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For anyone still struggling with this issue and disliking the idea of a krisp-patcher script, I have created a generic electron-wrapper that allows for any url. At the time of writing, support for external urls, screen sharing, spell checking, window management, and _krisp_ is possible! You can use my derivation at: [electron-wrapper.nix](https://github.com/David-Kopczynski/nix/blob/55de5d5b97f44905e51e273ad7b2d22bb3c05aef/derivations/electron-wrapper.nix) with your discord config like this: [discord.nix](https://github.com/David-Kopczynski/nix/blob/55de5d5b97f44905e51e273ad7b2d22bb3c05aef/install/discord.nix). This should (as far as I know) be fine with their TOS, the reason I chose to make this wrapper!

Im actually actively working to fix this exact issue and intended to package it officially and send a pull request to the maintainers of the discord.nix pkg. Can you help? I'd like to include you for credit at least, you did most of the leg work here
