From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam fails to open
Date: Fri, 17 Mar 2023 19:17:32 +0000
Message-ID: <221698.c1474297925@nixpkgs.nixlore.dev>
In-Reply-To: <221698@nixpkgs.nixlore.dev>
References: <221698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221698#issuecomment-1474297925
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out I had to use [programs.steam.enable](https://search.nixos.org/options?channel=22.11&show=programs.steam.enable&from=0&size=50&sort=relevance&type=packages&query=steam) instead of the package directly.
Can an indication to use that be in the long description of [the steam package](https://search.nixos.org/packages?channel=22.11&show=steam&from=0&size=50&sort=relevance&type=packages&query=steam) please? 
Just like [solaar indicates appropriate option in longDescription](https://search.nixos.org/packages?channel=22.11&show=solaar&from=0&size=50&sort=relevance&type=packages&query=solaar)
