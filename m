From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluemail: init at 1.131.4-1795
Date: Thu, 22 Sep 2022 08:13:35 +0000
Message-ID: <154284.rc977339403@nixpkgs.nixlore.dev>
In-Reply-To: <154284.rc783278012@nixpkgs.nixlore.dev>
References: <154284@nixpkgs.nixlore.dev> <154284.rc783278012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154284#discussion_r977339403
X-GitHub-Login: onny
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

Thanks @SuperSandro2000 that worked. I would like to prefer this approach since it is already working. I added a comment on how to manually update it in case there's a new version
