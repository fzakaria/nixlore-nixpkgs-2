From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Thu, 28 Apr 2022 17:59:34 +0000
Message-ID: <161788.c1112504691@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1112504691
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In the perfect case a user would see the desktop directly. If it takes some time to get there, it should be communicated either by text or Plymouth screen. They should not have to manually start the desktop.

Agreed, so in that case the line about desktops should be removed, and the rest should only appear if a user is using the minimal ISO. As for plymouth, I think that's a good idea, also not sure about it as a default. I'll test it out and see
