From: "da-am" <da-am@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Teradici PCoIP Client
Date: Fri, 22 Dec 2023 08:07:15 +0000
Message-ID: <239042.c1867367007@nixpkgs.nixlore.dev>
In-Reply-To: <239042@nixpkgs.nixlore.dev>
References: <239042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239042#issuecomment-1867367007
X-GitHub-Login: da-am
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried packaging from the deb to an appimage but ran into QT problems. Had an idea to run the windows exe with wine.... and it works! Performance isn't bad, seems to be about the same as the linux client. So steps are to download the windows pcoip - [[windows pcoip client download]](https://dl.teradici.com/DeAdBCiUYInHcSTy/pcoip-client/raw/names/pcoip-client-exe/versions/23.12.2/pcoip-client_23.12.2.exe)](https://dl.teradici.com/DeAdBCiUYInHcSTy/pcoip-client/raw/names/pcoip-client-exe/versions/23.12.2/pcoip-client_23.12.2.exe), run the installer with wine.

A native package would be great but this is will get me onto Nixos for my daily driver.
