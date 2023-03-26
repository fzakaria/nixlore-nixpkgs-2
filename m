From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman-desktop: init at 0.12.0
Date: Sun, 26 Mar 2023 11:00:07 +0000
Message-ID: <222727.rc1148529936@nixpkgs.nixlore.dev>
In-Reply-To: <222727.patch.55024cd307e4@nixpkgs.nixlore.dev>
References: <222727@nixpkgs.nixlore.dev> <222727.patch.55024cd307e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222727#discussion_r1148529936
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman-desktop/default.nix b/pkgs/applications/virtualization/podman-desktop/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +, makeDesktopItem
> +,
> +}:
> +
> +stdenv.mkDerivation (self: {
> +  pname = "podman-desktop";
> +  version = "0.12.0";
> +  name = "${self.pname}-${self.version}";

No need to set name explicitly.
