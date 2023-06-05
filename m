From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't access cache.nixos.org from Iran
Date: Mon, 05 Jun 2023 08:09:38 +0000
Message-ID: <235987.c1576303430@nixpkgs.nixlore.dev>
In-Reply-To: <235987@nixpkgs.nixlore.dev>
References: <235987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235987#issuecomment-1576303430
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fastly (which is our (apparently not so) global CDN) might very well be blocking traffic from Iran due to export restrictions as they're a US company.

There's a community mirror in China which you might be able to use instead. Instructions here:
https://github.com/dramforever/mirror-web/blob/d7e263d4fe9a9e3078f819468cec18e1c11cf832/_posts/help/2019-02-17-nix.md
