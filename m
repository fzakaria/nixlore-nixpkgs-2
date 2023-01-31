From: "NoelGisler" <NoelGisler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] packaged Udev Rules for Steam-Devices Gaming Controllers in a NixPkg
Date: Tue, 31 Jan 2023 19:19:07 +0000
Message-ID: <213801.c1410934349@nixpkgs.nixlore.dev>
In-Reply-To: <213801@nixpkgs.nixlore.dev>
References: <213801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213801#issuecomment-1410934349
X-GitHub-Login: NoelGisler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, I'm sorry, i'm not used to GitHub and i expected a pop-up. After i converted it away from a draft, i didn't find the button to re-draft it, so i assumed that only repo-owners can mark something as a draft. found it now and fixed it ✌🏼 
Githubs Docs are actually really decent! (i still like the console and gitea more though)

----------------------------------------------------------

you mean hardware.steam-hardware.enable?
yeah, i realized by now that that was and is what i was trying to do from the beginning.
but in my opinion it has 2 flaws:
1. like you said, it seems to be a larger package than mine
2. it's labelled incorrectly:
the name is steam-hardware instead of the correct and widely used steam-devices and, more importantly:
the description suggests it only works for first-party hardware such as the HTC Vive and the Steam Controller, when the Steam-Devices Repo actually also contains multiple other devices such as the Nintendo switch pro Controller

wouldn't it be smarter to make a new, correctly labeled module and depreciate the old one?
or should i just change the description of it for the sake of legacy compatibility?
i would suggest to make a new one, as the same package in other distros / repos is also called steam-devices (i.e. Fedora Linux) and that's how it gets recommended and referred to in the Linux Gaming community
