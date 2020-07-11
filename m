From: "f4814" <f4814@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openrazer daemon stopped working
Date: Sat, 11 Jul 2020 22:04:21 +0000
Message-ID: <92959.c657136954@nixpkgs.nixlore.dev>
In-Reply-To: <92959@nixpkgs.nixlore.dev>
References: <92959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92959#issuecomment-657136954
X-GitHub-Login: f4814
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason I can only reproduce the part where `sudo systemctl status openrazer-daemon` does not work.

Razergenie works and there is a running openrazer process for some reason.

I think I have seen a similar error message from razergenie once while packaging it. However it resolved itself before I could investigate further.

#### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.50, NixOS, 20.03.2506.68c599acd58 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"nixos-20.03.2506.68c599acd58, nixcfg"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
