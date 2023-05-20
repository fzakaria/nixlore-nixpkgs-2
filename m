From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: fix file picker crashing
Date: Sat, 20 May 2023 22:16:23 +0000
Message-ID: <233077.c1556028324@nixpkgs.nixlore.dev>
In-Reply-To: <233077@nixpkgs.nixlore.dev>
References: <233077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233077#issuecomment-1556028324
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Change looks good to me, although it didn't crash for me before, probably because I use GNOME desktop, so I didn't verify it's actually fixed now.
>
> Seeing that `tor-browser-bundle-bin` also doesn't have `wrapGAppsHook` do you have the same issue there?

I am not sure, I don't use either, I was just told to fix it. Though a real solution would be to package the program from source via `buildMozillaMach` like `librewolf` see -> <https://github.com/NixOS/nixpkgs/tree/master/pkgs/applications/networking/browsers/librewolf>
