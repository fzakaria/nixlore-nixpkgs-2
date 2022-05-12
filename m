From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Thu, 12 May 2022 07:54:50 +0000
Message-ID: <172660.c1124652445@nixpkgs.nixlore.dev>
In-Reply-To: <172660@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#issuecomment-1124652445
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Exposing the open attribute inside nvidiaPackages is likely to cause confusions, how can we trick hydra into building a passthru attribute?

You mean mixing the the full runfile expressions (`stable`, `beta`) with just the `.ko` expression?
Maybe we could expose something in lines of `nvidia_ko_open_515 = nvidiaPackages.beta.open` in `linux-kernels.nix`?
