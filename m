From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOs: Can't connect to a WEP network: failure to add network: invalid message format
Date: Wed, 15 Jun 2022 17:15:48 +0000
Message-ID: <177501.c1156732191@nixpkgs.nixlore.dev>
In-Reply-To: <177501@nixpkgs.nixlore.dev>
References: <177501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177501#issuecomment-1156732191
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, thanks a lot for pointing this! That's a bit strange to remove WEP, is there any reasons for that? In particular, shouldn't NixOs enable this by default? Is it to force people to update their internet Box to the secure WPA? Unless Windows is doing the same, I guess it will only cause issues to linux users.

Also, shall I play with overrideAttrs to set `CONFIG_WEP=y`, or is there a more modern approach?
