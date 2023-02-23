From: "greydot" <greydot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latte-dock clicking on items does nothing
Date: Thu, 23 Feb 2023 23:43:59 +0000
Message-ID: <212828.c1442579660@nixpkgs.nixlore.dev>
In-Reply-To: <212828@nixpkgs.nixlore.dev>
References: <212828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212828#issuecomment-1442579660
X-GitHub-Login: greydot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Curious. I can't reproduce this. Could you try cleaning latte-dock qml cache (`latte-dock --cc`) and trying again?

>[aroun@nixos:~]$ plasmashell -v
>plasmashell 5.26.4
>Segmentation fault (core dumped)

Can't reproduce this either with Plasma 5.27.
