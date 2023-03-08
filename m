From: "nullishamy" <nullishamy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: grapejuice can be broken by new wine versions
Date: Wed, 08 Mar 2023 20:29:26 +0000
Message-ID: <220062.c1460836863@nixpkgs.nixlore.dev>
In-Reply-To: <220062@nixpkgs.nixlore.dev>
References: <220062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220062#issuecomment-1460836863
X-GitHub-Login: nullishamy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It stores it under the key `default_wine_home`, implying that will be used as a fallback(?)

Could open an issue on the grapejuice repo and see what they have to say. Worth noting that regenerating the config file with `grapejuice first-time-setup` will resolve the new path and work fine.
