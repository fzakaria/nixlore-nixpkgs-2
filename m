From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: add randomizedDelaySec and persistent options
Date: Sun, 31 Jan 2021 13:46:58 +0000
Message-ID: <111458.rc567428837@nixpkgs.nixlore.dev>
In-Reply-To: <111458.patch.e762478e9c3a@nixpkgs.nixlore.dev>
References: <111458@nixpkgs.nixlore.dev> <111458.patch.e762478e9c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111458#discussion_r567428837
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -292,6 +300,35 @@ in {
> [...]
>            };
>  
> +          randomizedDelaySec = mkOption {
> +              default = "0";
> +              type = types.str;
> +              example = "45min";
> +              description = ''
> +                  Add a randomized delay before each automatic upgrade.

"automatic upgrade" -> "backup run"?
