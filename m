From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: input-remapper service does not start
Date: Wed, 07 Jun 2023 12:44:25 +0000
Message-ID: <236441.c1580740661@nixpkgs.nixlore.dev>
In-Reply-To: <236441@nixpkgs.nixlore.dev>
References: <236441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236441#issuecomment-1580740661
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ### Steps To Reproduce
> Steps to reproduce the behavior:
> 
> ```shell
> sudo nix-env -iA nixos.input-remapper
> sudo systemctl enable-then-start input-remapper.service # even after reboot
> ```

that will not work, use the nixos module.
