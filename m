From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluemail: init at 1.131.4-1795
Date: Wed, 21 Sep 2022 13:02:27 +0000
Message-ID: <154284.rc976479128@nixpkgs.nixlore.dev>
In-Reply-To: <154284.rc783278012@nixpkgs.nixlore.dev>
References: <154284@nixpkgs.nixlore.dev> <154284.rc783278012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154284#discussion_r976479128
X-GitHub-Login: SuperSandro2000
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

```suggestion
    url = "https://web.archive.org/web/20220921124548/https://download.bluemail.me/BlueMail/deb/BlueMail.deb";
```
