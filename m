From: "mode89" <mode89@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails if /mnt is not empty
Date: Mon, 24 Jul 2023 03:18:07 +0000
Message-ID: <244643.c1647138334@nixpkgs.nixlore.dev>
In-Reply-To: <244643@nixpkgs.nixlore.dev>
References: <244643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244643#issuecomment-1647138334
X-GitHub-Login: mode89
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @kirillrdy.

> Is there a reason why you can simply use nixos-install -I nixos-config=/path/to/configuration.nix

I guess, I could do it. Though, in that case I would have to have two copies of the configuration repository: one on the temporary filesystem made by the live CD, and the second - on the target's drive.
