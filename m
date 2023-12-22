From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Fri, 22 Dec 2023 15:05:44 +0000
Message-ID: <224881.rc1435144340@nixpkgs.nixlore.dev>
In-Reply-To: <224881.patch.d2ddd8d49eee@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev> <224881.patch.d2ddd8d49eee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1435144340
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/pihole-web.nix b/nixos/modules/services/web-apps/pihole-web.nix
> @@ -0,0 +1,128 @@
> [...]
> +              subject.user == "${ftlCfg.user}") {
> +              return polkit.Result.YES;
> +          }
> +      });
> +    '';
> +  };
> +
> +  meta.doc = ./pihole-web.md;

What about `meta.maintainers`?
