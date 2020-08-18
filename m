From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cloud-init: 0.7.9 -> 20.2 (python3!)
Date: Tue, 18 Aug 2020 14:13:03 +0000
Message-ID: <95746.rc472228620@nixpkgs.nixlore.dev>
In-Reply-To: <95746.rc472161330@nixpkgs.nixlore.dev>
References: <95746@nixpkgs.nixlore.dev> <95746.rc472161330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95746#discussion_r472228620
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/cloud-init/default.nix b/pkgs/tools/virtualization/cloud-init/default.nix
> @@ -1,40 +1,83 @@
> [...]
> -  src = fetchurl {
> -    url = "https://launchpad.net/cloud-init/trunk/${version}/+download/cloud-init-${version}.tar.gz";
> -    sha256 = "0wnl76pdcj754pl99wxx76hkir1s61x0bg0lh27sdgdxy45vivbn";
> +  src = fetchFromGitHub {
> +    owner = "canonical";
> +    repo = "cloud-init";
> +    rev = version;
> +    sha256 = "sha256-QeY/fdIIUSsp5oNxyRtZwpTB747Jf5KAJuYY9yiKUvc=";

Yes. nix1 was removed a while ago. We have a few of them in nixpkgs already. @edolstra or somebody else gave green light in the past. I don't remember which thread though.
