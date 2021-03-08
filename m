From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: 1.26.0 -> 1.30.0
Date: Mon, 08 Mar 2021 15:00:53 +0000
Message-ID: <115421.c792813241@nixpkgs.nixlore.dev>
In-Reply-To: <115421@nixpkgs.nixlore.dev>
References: <115421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115421#issuecomment-792813241
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can do, will do it when I'm back near my laptop. Should it still be `networkmanager`, or `NetworkManager` to match VPN plugins and upstream mirror naming?

ehh, those should be changed to `NetworkManager` -. `networkmanager` eventually, since I believe our manual states to convert that to lowercase. For now I'd be fine with just correcting what's `networkmanager`.
