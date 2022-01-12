From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluemail: init at 1.131.4-1795
Date: Wed, 12 Jan 2022 17:09:57 +0000
Message-ID: <154284.rc783278012@nixpkgs.nixlore.dev>
In-Reply-To: <154284.patch.81091deb2c96@nixpkgs.nixlore.dev>
References: <154284@nixpkgs.nixlore.dev> <154284.patch.81091deb2c96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154284#discussion_r783278012
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/bluemail/default.nix b/pkgs/applications/networking/mailreaders/bluemail/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +, libxshmfence }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "bluemail";
> +  version = "1.1.119";
> +
> +  src = fetchurl {
> +    url = "https://download.bluemail.me/BlueMail/deb/BlueMail.deb";

This URL doesn't include the version. You may have to switch to an archived download if this is the only download link.
