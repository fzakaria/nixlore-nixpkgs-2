From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picoprobe-udev-rules: init at unstable-2023-01-31
Date: Tue, 31 Jan 2023 01:22:58 +0000
Message-ID: <213420.rc1091329432@nixpkgs.nixlore.dev>
In-Reply-To: <213420.patch.ac64ad4c5ae3@nixpkgs.nixlore.dev>
References: <213420@nixpkgs.nixlore.dev> <213420.patch.ac64ad4c5ae3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213420#discussion_r1091329432
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/picoprobe-udev-rules/default.nix b/pkgs/os-specific/linux/picoprobe-udev-rules/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +#   services.udev.packages = [ pkgs.picoprobe-udev-rules ];
> +
> +stdenv.mkDerivation rec {
> +  pname = "picoprobe-udev-rules";
> +  version = "0.0.1";
> +
> +  src = fetchurl {
> +    url = "https://probe.rs/files/69-probe-rs.rules";

Aren't there some *permanent* url whose content won't change over time?
