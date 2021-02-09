From: "AmineChikhaoui" <AmineChikhaoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-compute-config: Reintroduce fetch-ssh-keys
Date: Tue, 09 Feb 2021 23:49:25 +0000
Message-ID: <110784.rc573335494@nixpkgs.nixlore.dev>
In-Reply-To: <110784.rc565496030@nixpkgs.nixlore.dev>
References: <110784@nixpkgs.nixlore.dev> <110784.rc565496030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110784#discussion_r573335494
X-GitHub-Login: AmineChikhaoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/google-compute-config.nix b/nixos/modules/virtualisation/google-compute-config.nix
> @@ -69,6 +69,69 @@ in
>    # GC has 1460 MTU
>    networking.interfaces.eth0.mtu = 1460;
>  
> +  systemd.services.fetch-ssh-keys = {

@flokli yeah I think it would be good to support oslogin, I'm not sure how much work in NixOPS is needed for that but it could be an improvement that we add later.
For now, I think it would be good to revive the image first to be able to release NixOPS 2.0. And then we should work on making oslogin work as well. But I agree for the images that will be used by NixOPS we could set this to true.
