From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepalived: fixup `virtualRouterId` documentation
Date: Fri, 14 Jul 2023 05:54:35 +0000
Message-ID: <243004.rc1263324197@nixpkgs.nixlore.dev>
In-Reply-To: <243004.patch.ee38adc8e2fa@nixpkgs.nixlore.dev>
References: <243004@nixpkgs.nixlore.dev> <243004.patch.ee38adc8e2fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243004#discussion_r1263324197
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/keepalived/vrrp-instance-options.nix b/nixos/modules/services/networking/keepalived/vrrp-instance-options.nix
> @@ -24,7 +24,7 @@ with lib;
>      virtualRouterId = mkOption {
>        type = types.int;

Shall we use `types.ints.between 1 255`
