From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perl: warning: Setting locale failed after migration to nixos-22.11 channel
Date: Sat, 07 Jan 2023 13:08:36 +0000
Message-ID: <208080.c1374476191@nixpkgs.nixlore.dev>
In-Reply-To: <208080@nixpkgs.nixlore.dev>
References: <208080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208080#issuecomment-1374476191
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you reopen this? This is IMO a breaking bug in the 22.11 release, and the entry in the release notes really isn't anywhere near clear enough about the potential for breakage.

Edit: In my case, manually adding the relevant locales to supportedLocales did not fix it. I had to add the "all" entry instead.
