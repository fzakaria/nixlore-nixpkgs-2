From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: disable DEBUG_INFO_BTF by default
Date: Mon, 11 Oct 2021 20:24:00 +0000
Message-ID: <141284.c940415848@nixpkgs.nixlore.dev>
In-Reply-To: <141284@nixpkgs.nixlore.dev>
References: <141284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141284#issuecomment-940415848
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build nixpkgs/cf887eb36fb74d8d440ffdf4a8f35dd8e866826b#linuxPackages.zfs` a commit before the enabling of btf (if i did it correctly)

edit: for some reason it still gives me a 15M `result` but checking out that commit i get a 3M
