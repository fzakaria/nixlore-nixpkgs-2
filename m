From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird: Enable official branding by default
Date: Thu, 13 Aug 2020 17:44:32 +0000
Message-ID: <94880.rc470134409@nixpkgs.nixlore.dev>
In-Reply-To: <94880.patch.1407bada0284@nixpkgs.nixlore.dev>
References: <94880@nixpkgs.nixlore.dev> <94880.patch.1407bada0284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94880#discussion_r470134409
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/thunderbird/default.nix b/pkgs/applications/networking/mailreaders/thunderbird/default.nix
> @@ -60,25 +60,29 @@
> [...]
>  }:
>  
>  assert waylandSupport -> gtk3Support == true;
>  
>  stdenv.mkDerivation rec {
>    pname = "thunderbird";
> -  version = "78.1.0";
> +  version = "78.1.1";

can this be two separate commits, one for the bump, one for the branding? Can be in the same PR, otherwise LGTM.
