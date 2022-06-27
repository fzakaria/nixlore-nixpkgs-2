From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nitter fails to load any twitter profile
Date: Mon, 27 Jun 2022 08:30:46 +0000
Message-ID: <179286.c1167047289@nixpkgs.nixlore.dev>
In-Reply-To: <179286@nixpkgs.nixlore.dev>
References: <179286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179286#issuecomment-1167047289
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thank you for reporting this issue!

Could you specify which version of NixOS you are currently using?
NixOS 21.11 oldstable contains a version of Nitter which does not like the new twitter API, making user profiles buggy. It is fixed in NixOS 22.05 stable.

Are you running the service behind a reverse proxy?
I am using the following configuration on NixOS 22.05 and Nitter works fine (except videos for some reasons): https://gitlab.crans.org/erdnaxe/nixos/-/blob/973f9223ce546f5ec07cefc1e91eacfca3518b1a/services/nitter.nix
