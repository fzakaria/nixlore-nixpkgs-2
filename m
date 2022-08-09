From: "GeorgesAlkhouri" <GeorgesAlkhouri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UnityHub new 3.0 package change
Date: Tue, 09 Aug 2022 14:04:56 +0000
Message-ID: <176783.c1209427564@nixpkgs.nixlore.dev>
In-Reply-To: <176783@nixpkgs.nixlore.dev>
References: <176783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176783#issuecomment-1209427564
X-GitHub-Login: GeorgesAlkhouri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the [appimage](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/appimage/default.nix#L46) code `buildFHSUserEnv` seems to be the way. ![image](https://user-images.githubusercontent.com/6077574/183669630-f66e77c1-35a7-481b-b132-acdd00f9ad24.png)
