From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mounting a btrfs with LUKS is not working with Flakes
Date: Sun, 14 Feb 2021 20:38:30 +0000
Message-ID: <113152.c778838228@nixpkgs.nixlore.dev>
In-Reply-To: <113152@nixpkgs.nixlore.dev>
References: <113152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113152#issuecomment-778838228
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a workaround, removing the `fsType` worked: https://github.com/thiagokokada/nix-configs/commit/1e9faad186b2547d941cfd1e87f7cf3ea63e3450#diff-089e089cb5879be1e33c6e828a0c290b38b72038e369e2c763aa7df8f7fce220R28
