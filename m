From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phylactery: use buildGoModule
Date: Wed, 25 Jan 2023 19:03:09 +0000
Message-ID: <208980.c1404097021@nixpkgs.nixlore.dev>
In-Reply-To: <208980@nixpkgs.nixlore.dev>
References: <208980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208980#issuecomment-1404097021
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @aaronjheng :D - I am wondering if this is part of a grander effort / what the reason behind the motivation is.

I see a handful of the changes you have proposed, but I am wondering if it's worth adding the maintenance burden on the nixpkgs side of things. If upstreams have opted to not support modules I don't think it makes sense for nixpkgs to carry patched that add them.
