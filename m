From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoprism: init at 2020-09-21
Date: Thu, 09 Dec 2021 23:36:45 +0000
Message-ID: <99016.c990402854@nixpkgs.nixlore.dev>
In-Reply-To: <99016@nixpkgs.nixlore.dev>
References: <99016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99016#issuecomment-990402854
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've had another look at this but I don't really like the node2nix approach, because it generates so many intermediary files. I'd prefer using npmlock2nix, but that cannot be included in nixpkgs. In the meantime I found a flake at https://github.com/GTrunSec/photoprism2nix, which I might improve on. If someone else want's to continue this effort here, feel free.
