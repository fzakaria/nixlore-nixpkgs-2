From: "ErrorNoInternet" <ErrorNoInternet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: AstrillVPN
Date: Mon, 02 Oct 2023 13:38:09 +0000
Message-ID: <247071.c1743034674@nixpkgs.nixlore.dev>
In-Reply-To: <247071@nixpkgs.nixlore.dev>
References: <247071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247071#issuecomment-1743034674
X-GitHub-Login: ErrorNoInternet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello , I'm also trying to make this work . I made a service in my configuration.nix that replicate the one the installation script is doing , I also copied the . application file . The problem I have right now is that I can't find the right gtk2 package in nixos , it just tells me that it can't find it when I try to launch the app . Also I contacted astrill , they told me that in china using the app is the only way , you can't generate OpenVPN or wire guard configurations and use a 3rd party app (maybe you didn't know that ) Did you get any update ?

I am using MullvadVPN comfortably which is why I haven't been testing Astrill. Mullvad connects with regular WireGuard without any obfuscation (but they do offer SSH, Shadowsocks, and V2ray).

I don't seem to have dependency issues when I run it (at least with steam-run). I have steam installed and maybe it also installed some GTK-related stuff.
