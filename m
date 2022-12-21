From: "OlivierCazade" <OlivierCazade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg segfaulting on login (after greeter) with nvidia drivers
Date: Wed, 21 Dec 2022 21:29:52 +0000
Message-ID: <206663.c1362106549@nixpkgs.nixlore.dev>
In-Reply-To: <206663@nixpkgs.nixlore.dev>
References: <206663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206663#issuecomment-1362106549
X-GitHub-Login: OlivierCazade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

I had similar issue, Xorg segfaulting with nvidia driver after upgrading to 22.11. I can also confirm that the overlay also fixed the issue here. Thanks.

If anyone also find this thread, please note that you need a lot of swap to recompile webkitgtk otherwise the build will be killed.
