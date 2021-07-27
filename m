From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom_sta: wifi interface showing up as eth0 since a recent nixos-unstable update
Date: Tue, 27 Jul 2021 21:08:17 +0000
Message-ID: <110898.c887836046@nixpkgs.nixlore.dev>
In-Reply-To: <110898@nixpkgs.nixlore.dev>
References: <110898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110898#issuecomment-887836046
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes.

```
jui 27 16:57:56 laptop kernel: eth0: Broadcom BCM43b1 802.11 Hybrid Wireless Controller 6.30.223.271 (r587334)
```

 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.11.20210724.dd14e5d (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210707_02dd6bb`
 - channels(root): `"nixos-21.03pre261422.1a57d96edd1"`
 - channels(bbigras): `"home-manager, nixpkgs-21.03pre262186.e49e3a756b3"`
 - nixpkgs: `/home/bbigras/.nix-defexpr/channels/nixpkgs`
