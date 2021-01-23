From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/nomad: add extraSettingsPaths option to nomad service
Date: Sat, 23 Jan 2021 17:18:10 +0000
Message-ID: <109761.rc563176429@nixpkgs.nixlore.dev>
In-Reply-To: <109761.rc559807108@nixpkgs.nixlore.dev>
References: <109761@nixpkgs.nixlore.dev> <109761.rc559807108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109761#discussion_r563176429
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -49,6 +49,18 @@ in
>          '';
>        };
>  
> +      settingsFiles = mkOption {

I think this is addressed by the fact that you can specify a directory in `extraSettingsPaths`.
