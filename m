From: "medusalix" <medusalix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: 0.4 -> 0.5
Date: Sat, 27 Jun 2020 20:32:05 +0000
Message-ID: <91403.rc446564713@nixpkgs.nixlore.dev>
In-Reply-To: <91403.rc445249867@nixpkgs.nixlore.dev>
References: <91403@nixpkgs.nixlore.dev> <91403.rc445249867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91403#discussion_r446564713
X-GitHub-Login: medusalix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xow/default.nix b/pkgs/misc/drivers/xow/default.nix
> @@ -20,7 +25,14 @@ stdenv.mkDerivation rec {
>      "MODPDIR=${placeholder ''out''}/lib/modprobe.d"
>      "SYSDDIR=${placeholder ''out''}/lib/systemd/system"

Yes, I also gave this a second thought and I stumbled upon [this](https://git.kernel.org/pub/scm/utils/kernel/module-init-tools/module-init-tools.git/commit/?id=9454d710137be3799f343cc9d0f833f0802e2111) commit where additional config directories were added to `modprobe`. That means, I would be able to implement the solution @jtojnar suggested in an even more straight forward fashion.
I apologize for my slightly exaggerated description of the issues that would arise with such a change. It certainly won't be as bad as I initially thought, given that I don't plan on making changes to the config files very often.

@wgpierce I truly appreciate your support and your suggestion. If I need to add or remove something to the config files in the future, I'll definitely make sure to create a pinned issue about it.
