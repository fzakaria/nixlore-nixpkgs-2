From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/proxmox-lxc: use hostname provided by proxmox
Date: Mon, 21 Mar 2022 11:38:04 +0000
Message-ID: <164698.c1073790712@nixpkgs.nixlore.dev>
In-Reply-To: <164698@nixpkgs.nixlore.dev>
References: <164698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164698#issuecomment-1073790712
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`mkDefault` will break with morph, and probably other deployment tools. Needs to be changed to an option just like `manageNetwork`.
