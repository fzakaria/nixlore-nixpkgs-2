From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Sat, 17 Jul 2021 11:03:16 +0000
Message-ID: <130380.rc671672417@nixpkgs.nixlore.dev>
In-Reply-To: <130380.patch.b2292021e2e6@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev> <130380.patch.b2292021e2e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#discussion_r671672417
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/pantheon/apps/switchboard-plugs/onlineaccounts/default.nix b/pkgs/desktops/pantheon/apps/switchboard-plugs/onlineaccounts/default.nix
> @@ -40,36 +42,25 @@ stdenv.mkDerivation rec {
>      meson
>      ninja
>      pkg-config
> -    vala_0_46
> +    vala_0_52

Can we just use `vala`?
