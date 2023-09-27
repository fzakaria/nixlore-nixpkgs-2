From: "relief-melone" <relief-melone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: options.json.drv (no mistune BaseRenderer)
Date: Wed, 27 Sep 2023 18:40:53 +0000
Message-ID: <256705.c1737903062@nixpkgs.nixlore.dev>
In-Reply-To: <256705@nixpkgs.nixlore.dev>
References: <256705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256705#issuecomment-1737903062
X-GitHub-Login: relief-melone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> same issue here as well
> 
> ```
>  - system: `"x86_64-linux"`
>  - host os: `Linux 6.5.2, NixOS, 23.11 (Tapir), 23.11pre525972.ace5093e36ab`
>  - multi-user?: `yes`
>  - sandbox: `yes`
>  - version: `nix-env (Nix) 2.17.0`
>  - channels(root): `"nixos"`
>  - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
> ```

can confirm that in my case it was also a mismatch between the home-manager and nixpkgs channel. Changing the channel to unstable for the home manager as well fixed it
