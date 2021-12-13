From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] getdns, stubby: update 1.6.0 -> 1.7.0, 0.3.0 -> 0.4.0
Date: Mon, 13 Dec 2021 19:53:35 +0000
Message-ID: <124783.rc768074049@nixpkgs.nixlore.dev>
In-Reply-To: <124783.patch.0f3cbeaadd00@nixpkgs.nixlore.dev>
References: <124783@nixpkgs.nixlore.dev> <124783.patch.0f3cbeaadd00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124783#discussion_r768074049
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/stubby.nix b/nixos/modules/services/networking/stubby.nix
> @@ -1,180 +1,38 @@
> [...]
> +  confFile = settingsFormat.generate "stubby.yml" cfg.settings;
> +in {
>    options = {
>      services.stubby = {
>  
>        enable = mkEnableOption "Stubby DNS resolver";
>  
> -      fallbackProtocols = mkOption {

can you add mkRemovedOptionsModule for the the options you remove?
