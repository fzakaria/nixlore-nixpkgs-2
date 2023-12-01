From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Monado: Using Monado and SteamVR
Date: Fri, 01 Dec 2023 13:16:57 +0000
Message-ID: <258196.c1836104496@nixpkgs.nixlore.dev>
In-Reply-To: <258196@nixpkgs.nixlore.dev>
References: <258196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258196#issuecomment-1836104496
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So far I've manged to associate monado with SteamVR, though I found it was far more reliable to copy the files to my home directory from the package. So far as I've yet found there is no way to automatically update the association via Nix itself.

I've also had to write my own udev rule to make it so that the headset can be initialized. (Rift S)

That said, once it's all said and done, SteamVR Fails to initialize monado due to a missing .so file, so there's that.
