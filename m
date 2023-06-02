From: "doyougnu" <doyougnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty fails to launch
Date: Fri, 02 Jun 2023 12:00:41 +0000
Message-ID: <230218.c1573623013@nixpkgs.nixlore.dev>
In-Reply-To: <230218@nixpkgs.nixlore.dev>
References: <230218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230218#issuecomment-1573623013
X-GitHub-Login: doyougnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this exact issue and even tried earlier versions of kitty to no avail. A reboot fixed it, I realized I was testing after the upgrade from 22.11 -> 23.05 and something must have gotten messed up. If you experience this failure mode you can quickly tell by calling `glxinfo` and it should throw an X error similar to kitty's.
