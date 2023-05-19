From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/qemu-vm: refactor bootDisk using make-disk-image
Date: Fri, 19 May 2023 21:45:42 +0000
Message-ID: <207039.c1555289200@nixpkgs.nixlore.dev>
In-Reply-To: <207039@nixpkgs.nixlore.dev>
References: <207039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207039#issuecomment-1555289200
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR broke nixosTests.kexec.  It seems like the final Hydra eval had that test as broken, so maybe it's worth a look to see if any other tests were found to be broken during that eval and overlooked?
