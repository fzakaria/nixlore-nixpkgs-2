From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why does the sdImage builder compress the ext4 image regardless of `sdImage.compressImage`?
Date: Mon, 20 Dec 2021 20:21:29 +0000
Message-ID: <151359.c998242581@nixpkgs.nixlore.dev>
In-Reply-To: <151359@nixpkgs.nixlore.dev>
References: <151359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151359#issuecomment-998242581
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because without this the derivation is >3GB in size and hydra explodes.
