From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/installer: enable sshd by default
Date: Thu, 03 Sep 2020 20:35:46 +0000
Message-ID: <96991.rc483239833@nixpkgs.nixlore.dev>
In-Reply-To: <96991.rc483237167@nixpkgs.nixlore.dev>
References: <96991@nixpkgs.nixlore.dev> <96991.rc483237167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96991#discussion_r483239833
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
> @@ -51,22 +51,23 @@ with lib;
> [...]
>        The "nixos" and "root" accounts have empty passwords.
>  
> -      Type `sudo systemctl start sshd` to start the SSH daemon.
> -      You then must set a password for either "root" or "nixos"
> -      with `passwd` to be able to login.
> +      An ssh daemon is running. You then must set a password
> +      for either "root" or "nixos" with `passwd` or add an ssh key
> +      to /root/.ssh/authorized_keys be able to login.

I can change it.
