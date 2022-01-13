From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ergochat: init at 2.9.1 (+ module/test)
Date: Thu, 13 Jan 2022 10:11:25 +0000
Message-ID: <154805.rc783812781@nixpkgs.nixlore.dev>
In-Reply-To: <154805.rc783568833@nixpkgs.nixlore.dev>
References: <154805@nixpkgs.nixlore.dev> <154805.rc783568833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154805#discussion_r783812781
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ergochat.nix b/nixos/modules/services/networking/ergochat.nix
> @@ -0,0 +1,142 @@
> [...]
> +            ip-limits = {
> +              count = false;
> +              throttle = false;
> +            };
> +          };
> +          datastore = {
> +            autoupgrade = true;
> +            path = "/var/lib/ergo/ircd.db";

not sure if needed, but added it anyway
