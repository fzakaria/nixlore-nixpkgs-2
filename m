From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/grafana: drop insecure default secrets
Date: Mon, 31 Oct 2022 23:22:41 +0000
Message-ID: <198113.rc1009950961@nixpkgs.nixlore.dev>
In-Reply-To: <198113.patch.ec673cd95922@nixpkgs.nixlore.dev>
References: <198113@nixpkgs.nixlore.dev> <198113.patch.ec673cd95922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198113#discussion_r1009950961
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
> @@ -485,7 +484,6 @@ in {
>                  to work around that. Look at the documentation for details:
>                  <https://grafana.com/docs/grafana/latest/setup-grafana/configure-grafana/#file-provider>
>                '';
> -              default = "SW2YcwTIb9zpOOhoPsMm";

Likewise.
