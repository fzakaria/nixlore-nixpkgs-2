From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VirtualBox won't build with extensionPack
Date: Tue, 08 Nov 2022 15:59:37 +0000
Message-ID: <163831.c1307444600@nixpkgs.nixlore.dev>
In-Reply-To: <163831@nixpkgs.nixlore.dev>
References: <163831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163831#issuecomment-1307444600
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So not using the hardened profile for the build host fixed the build for us. This is pretty sad. If someone finds out which specific hardening feature breaks the build, this would be good to know. We have contacts to the VBox developers that might help with getting the issue fixed.
