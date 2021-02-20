From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mounting a btrfs with LUKS is not working with Flakes
Date: Sat, 20 Feb 2021 01:37:13 +0000
Message-ID: <113152.c782516974@nixpkgs.nixlore.dev>
In-Reply-To: <113152@nixpkgs.nixlore.dev>
References: <113152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113152#issuecomment-782516974
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, now I re-added the `fsType` and it worked.

My issue was during the initial installation, so maybe `nixos-rebuild` is working fine :thinking: ?
