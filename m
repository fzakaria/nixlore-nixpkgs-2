From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/security/vault: init
Date: Thu, 01 Sep 2022 22:49:57 +0000
Message-ID: <129426.rc961160282@nixpkgs.nixlore.dev>
In-Reply-To: <129426.rc961160091@nixpkgs.nixlore.dev>
References: <129426@nixpkgs.nixlore.dev> <129426.rc961160091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129426#discussion_r961160282
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/vault/keys.nix b/nixos/modules/security/vault/keys.nix
> @@ -0,0 +1,420 @@
> [...]
> +                    chown "${sink.user}:${sink.group}" "${dest}"
> +                fi
> +              '';
> +
> +              buildStandaloneKey =
> +              let
> +                  dest = "${key.folder}/${sink.name}";
> +              in

(I am trying to make sense of the whole order, it is a bit hard, I think, moving stuff in a library or encapsulating logic would help a lot here.)
