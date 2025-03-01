From: "Masrkai" <Masrkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: display progress bar
Date: Sat, 01 Mar 2025 23:52:43 +0000
Message-ID: <210663.c2692474853@nixpkgs.nixlore.dev>
In-Reply-To: <210663@nixpkgs.nixlore.dev>
References: <210663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210663#issuecomment-2692474853
X-GitHub-Login: Masrkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

like it was said in the issue: [nix/issues/1952](https://github.com/NixOS/nix/issues/1952)

> copying path '/nix/store/1fd29bwafkdacskmisn1k9dj8vhd4yfk-nix-2.0pre5968_a6c0b773-man' from 'https://cache.nixos.org'... [32/45 MB] (that's a huge man :D).

and the download speed

i think this would be PERFECT, and it's very very stupid and frustrating to see your system building for hours without a clue at what speed or what is completed and what isn't.

god bless nix-output-monitor creators, but hey, was implementing such a thing really that hard in the first place ? "Not as a separate project/package but as a default approach".
