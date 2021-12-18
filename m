From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] asusctl: init at 4.0.6
Date: Sat, 18 Dec 2021 12:55:58 +0000
Message-ID: <147786.c997198890@nixpkgs.nixlore.dev>
In-Reply-To: <147786@nixpkgs.nixlore.dev>
References: <147786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147786#issuecomment-997198890
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, supergfxd creates ``/etc/supergfxd.conf``.
This should be controlled by the nix configuration in ``nixos/supergfxctl.nix`` preferably.

Known options:
```
{
  "gfx_mode": "Hybrid",
  "gfx_managed": true,
  "gfx_vfio_enable": false
}
```
