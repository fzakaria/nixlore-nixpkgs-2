From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] signald: 0.13.1 -> 0.14.1 and add service
Date: Sun, 03 Oct 2021 11:25:27 +0000
Message-ID: <139472.rc720813211@nixpkgs.nixlore.dev>
In-Reply-To: <139472.patch.cb5186feead3@nixpkgs.nixlore.dev>
References: <139472@nixpkgs.nixlore.dev> <139472.patch.cb5186feead3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139472#discussion_r720813211
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/signald.nix b/nixos/modules/services/misc/signald.nix
> @@ -0,0 +1,102 @@
> [...]
> +  cfg = config.services.signald;
> +  dataDir = "/var/lib/signald";
> +  defaultUser = "signald";
> +in
> +{
> +  options.services.signald = {
> +    enable = mkEnableOption ''
> +      start the signald service with the socket at

The description would now be `Whether to enable start the signald service with the socket` which seems odd.
