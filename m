From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-extensions-cli: init at 0.9.5
Date: Thu, 06 Apr 2023 17:07:16 +0000
Message-ID: <222254.c1499369477@nixpkgs.nixlore.dev>
In-Reply-To: <222254@nixpkgs.nixlore.dev>
References: <222254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222254#issuecomment-1499369477
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Excellent! Can you please merge it in when the tests pass?

Yep I'm actually just giving @jtojnar a little bit of time if they had further input and otherwise planned to merge soon, don't worry :)

> I'm not sure why it's stuck on a darwin test if it's set to platform.linux.

Yeah the queue for aarch64-darwin is pretty long and it waits for a builder to be ready before it realizes eval will fail (which it should be able to tell from the path changes it calculates whether or not it even needs to queue darwin builds, but there may be reasons OfBorg doesn't do that and it might even be they just never implemented it)
