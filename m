From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnspeep: init at 0.1.2
Date: Sun, 08 Aug 2021 16:09:17 +0000
Message-ID: <133157.rc684796446@nixpkgs.nixlore.dev>
In-Reply-To: <133157.rc684795447@nixpkgs.nixlore.dev>
References: <133157@nixpkgs.nixlore.dev> <133157.rc684795447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133157#discussion_r684796446
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/dnspeep/default.nix b/pkgs/tools/security/dnspeep/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  cargoLock = {
> +    # update Cargo.lock every update
> +    lockFile = ./Cargo.lock;
> +    outputHashes = {
> +      "pcap-0.8.1" = "1nnfyhlhcpbl4i6zmfa9rvnvr6ibg5khran1f5yhmr9yfhmhgakd";
> +    };
> +  };

using `fetchurl` as `cargoLock.lockFile` utilizes ifd and upsets ofborg
