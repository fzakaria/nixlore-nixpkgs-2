From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: add randomizedDelaySec and persistent options
Date: Sun, 31 Jan 2021 14:38:27 +0000
Message-ID: <111458.rc567435506@nixpkgs.nixlore.dev>
In-Reply-To: <111458.patch.e762478e9c3a@nixpkgs.nixlore.dev>
References: <111458@nixpkgs.nixlore.dev> <111458.patch.e762478e9c3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111458#discussion_r567435506
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
> @@ -292,6 +300,35 @@ in {
> [...]
> +                  activated, the service unit is triggered immediately if it
> +                  would have been triggered at least once during the time when
> +                  the timer was inactive. Such triggering is nonetheless
> +                  subject to the delay imposed by RandomizedDelaySec=. This is
> +                  useful to catch up on missed runs of the service when the
> +                  system was powered down.
> +                  '';
> +          };

Please follow the formatting of the rest of file (indentation with 2 spaces, close `''` indented at the same level as where it was opened).
