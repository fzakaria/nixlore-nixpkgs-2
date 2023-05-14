From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mangohud no longer appears when loading games
Date: Sun, 14 May 2023 15:16:52 +0000
Message-ID: <230978.c1546922858@nixpkgs.nixlore.dev>
In-Reply-To: <230978@nixpkgs.nixlore.dev>
References: <230978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230978#issuecomment-1546922858
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mangohud uses its own internal copy of vulkan-headers: https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/tools/graphics/mangohud/default.nix#L64

So it's probably the loader? If it is though, it might be tricky to bisect...
