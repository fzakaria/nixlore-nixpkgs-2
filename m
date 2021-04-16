From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Fri, 16 Apr 2021 17:25:03 +0000
Message-ID: <89572.rc615011559@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc528356008@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc528356008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r615011559
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -211,9 +281,29 @@ in
>          RestrictNamespaces = true;
>          LockPersonality = true;
>          RestrictSUIDSGID = true;
> +
> +        Restart = "always";

Updated to use `on-failure`.
