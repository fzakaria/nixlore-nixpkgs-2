From: "binarydigitz01" <binarydigitz01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airshipper: 0.7.0 -> 0.10.0
Date: Tue, 06 Dec 2022 13:16:49 +0000
Message-ID: <204725.c1339368175@nixpkgs.nixlore.dev>
In-Reply-To: <204725@nixpkgs.nixlore.dev>
References: <204725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204725#issuecomment-1339368175
X-GitHub-Login: binarydigitz01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I was getting errors when I was trying to install veloren, we might need to package the patcher as well: https://github.com/veloren/Airshipper/blob/636405c81aee19d1103a6973b16922ac60804b01/flake.nix#L107
> 
> I will hand this to @yusdacra

At the moment, the entire flake of gitlab.com/veloren/veloren is broken, I can't even compile it. However, with airshipper, i have found that you need to delete ~/.local/share/airshipper, if there are any updates, due to the read only nature of nixos.
