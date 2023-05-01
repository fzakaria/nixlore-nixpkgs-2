From: "adam248" <adam248@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Muse Sounds Manager
Date: Mon, 01 May 2023 00:11:19 +0000
Message-ID: <216432.c1529178233@nixpkgs.nixlore.dev>
In-Reply-To: <216432@nixpkgs.nixlore.dev>
References: <216432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216432#issuecomment-1529178233
X-GitHub-Login: adam248
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at [AUR for Arch](https://aur.archlinux.org/packages/muse-hub-bin) they seem to use this URL for the src of the build:
https://pub-c7a32e5b5d834ec9aeef400105452a42.r2.dev/Muse_Hub.deb

When I went to the musehub site and tried to download the linux version of MuseHub I got the same URL:
https://pub-c7a32e5b5d834ec9aeef400105452a42.r2.dev/Muse_Hub.deb

- The main problem with this URL is that the file doesn't change it's name with a version update (so checksum/hashing is going to be an issue.) (aka, can't pin down a version)
- A second issue is that it appears to need to run a service as root user, which may cause some problems as well.

I will try and contact MuseHub and ask if they can have each version available as well for easier packaging in linux.
... to be continued...
