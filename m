From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/qemu-vm: Allow building a Nix store image instead of relying on 9p + more
Date: Fri, 08 Oct 2021 14:02:52 +0000
Message-ID: <140792.c938668923@nixpkgs.nixlore.dev>
In-Reply-To: <140792@nixpkgs.nixlore.dev>
References: <140792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140792#issuecomment-938668923
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp AFAIK, this should only increase disk usage on the builder. The disk image doesn't end up in the test's closure and I don't see why any of it should end up in the binary cache. Maybe someone with more insight into hydra can chime in, though :)
