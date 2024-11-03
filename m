From: "David-Kopczynski" <David-Kopczynski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: krisp module doesn't load
Date: Sun, 03 Nov 2024 20:50:21 +0000
Message-ID: <195512.c2453572823@nixpkgs.nixlore.dev>
In-Reply-To: <195512@nixpkgs.nixlore.dev>
References: <195512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195512#issuecomment-2453572823
X-GitHub-Login: David-Kopczynski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone still struggling with this issue and disliking the idea of a krisp-patcher script, I have created a generic electron-wrapper that allows for any url. At the time of writing, support for external urls, screen sharing, spell checking, window management, and *krisp* is possible! You can use my derivation at: [electron-wrapper.nix](https://github.com/David-Kopczynski/nix/blob/55de5d5b97f44905e51e273ad7b2d22bb3c05aef/derivations/electron-wrapper.nix) with your discord config like this: [discord.nix](https://github.com/David-Kopczynski/nix/blob/55de5d5b97f44905e51e273ad7b2d22bb3c05aef/install/discord.nix). This should (as far as I know) be fine with their TOS, the reason I chose to make this wrapper!
