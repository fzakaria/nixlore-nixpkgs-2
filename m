From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bcachefs: 2023-06-28 -> 2023-09-22
Date: Fri, 22 Sep 2023 09:54:06 +0000
Message-ID: <256638.rc1334164609@nixpkgs.nixlore.dev>
In-Reply-To: <256638@nixpkgs.nixlore.dev>
References: <256638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256638#discussion_r1334164609
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -29029,7 +29029,11 @@ with pkgs;
>      withNetworkd = true;
>      withLibidn2 = true;
>    };
> -
> +  # remove when util-linux 2.39.3 comes out
> +  systemdBcachefs = systemd.override {

Shouldn't we just pull the util-linux patch? Not so sure about a new systemd…
