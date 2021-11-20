From: "ratsclub" <ratsclub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p2pool: init at 1.4
Date: Sat, 20 Nov 2021 15:59:10 +0000
Message-ID: <146623.rc753688081@nixpkgs.nixlore.dev>
In-Reply-To: <146623.rc753683964@nixpkgs.nixlore.dev>
References: <146623@nixpkgs.nixlore.dev> <146623.rc753683964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146623#discussion_r753688081
X-GitHub-Login: ratsclub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/monero.nix b/nixos/modules/services/networking/monero.nix
> @@ -21,6 +21,8 @@ let
>  
>      rpc-bind-ip=${rpc.address}
>      rpc-bind-port=${toString rpc.port}
> +    zmq-pub=${zmq.pub.address}

Fixed!
