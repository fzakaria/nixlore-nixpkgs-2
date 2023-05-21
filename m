From: "panicgh" <panicgh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor-browser-bundle-bin: 12.0.5 -> 12.0.6
Date: Sun, 21 May 2023 12:23:42 +0000
Message-ID: <231708.c1556166704@nixpkgs.nixlore.dev>
In-Reply-To: <231708@nixpkgs.nixlore.dev>
References: <231708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231708#issuecomment-1556166704
X-GitHub-Login: panicgh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@felschr 

> Would you be interested in maintaining `tor-browser-bundle-bin` & perhaps also `mullvad-browser` with me?

I had to think about this for a while. I'm primarily just a TBB user and hence cared for bumping the version from time to time, which is quite an easy task. And this actually gets even easier when your update scripts are merged.
On the other hand, I don't yet fully understand the TBB Nix file with all the wrapping, changed config files etc. I currently don't use mullvad-browser, but it looks interesting so maybe I will give it a try.

So, yes, I can help maintain and test the package(s) but I may not know enough Nix yet to do more complex refactoring etc.

> Not sure if we can/should just remove the old maintainers or just leave them.

Good question. I don't know either. The least is probably to ping them and ask if they want to keep the role or if they want to step down. Independently, we can add ourselves to the list.
