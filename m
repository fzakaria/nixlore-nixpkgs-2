From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ipfs: add pinContentIDList option
Date: Wed, 24 Nov 2021 18:18:55 +0000
Message-ID: <147050.rc756329707@nixpkgs.nixlore.dev>
In-Reply-To: <147050.rc756038641@nixpkgs.nixlore.dev>
References: <147050@nixpkgs.nixlore.dev> <147050.rc756038641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147050#discussion_r756329707
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ipfs.nix b/nixos/modules/services/network-filesystems/ipfs.nix
> @@ -236,7 +242,31 @@ in
>  
>      systemd.packages = [ cfg.package ];
>  
> -    systemd.services.ipfs = {
> +    systemd.services.ipfs =

If there's another way to do this, it'd be great. I just haven't been able to find one, this PR is more of an idea that I had and implemented poorly. I would be very happy if someone could formulate a better way of doing this. I don't think that users will be annoyed by this behavior, but it would be better if it could be done without restarting the service.
