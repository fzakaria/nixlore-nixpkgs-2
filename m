From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tvheadend: add tvheadend-latest alonside tvheadend
Date: Wed, 06 Jul 2022 08:42:12 +0000
Message-ID: <168620.rc914577752@nixpkgs.nixlore.dev>
In-Reply-To: <168620.patch.50a4ddf30409@nixpkgs.nixlore.dev>
References: <168620@nixpkgs.nixlore.dev> <168620.patch.50a4ddf30409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168620#discussion_r914577752
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tvheadend/default.nix b/pkgs/servers/tvheadend/default.nix
> @@ -1,82 +1,99 @@
> [...]
> -    version = "2020-05-18";
> -    src = fetchFromGitHub {
> -      owner = "tvheadend";
> -      repo = "dtv-scan-tables";
> -      rev = "e3138a506a064f6dfd0639d69f383e8e576609da";
> -      sha256 = "19ac9ds3rfc2xrqcywsbd1iwcpv7vmql7gp01iikxkzcgm2g2b6w";
> +    tvheadend-latest = {
> +      version = "master-9a51cea";

This format should be unstable-XXXX-XX-XX where XXXX-XXXX is the date of the commit.
