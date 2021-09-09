From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux-router: init at 0.6.2
Date: Thu, 09 Sep 2021 22:13:43 +0000
Message-ID: <137133.rc705736616@nixpkgs.nixlore.dev>
In-Reply-To: <137133.patch.f6211582a16c@nixpkgs.nixlore.dev>
References: <137133@nixpkgs.nixlore.dev> <137133.patch.f6211582a16c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137133#discussion_r705736616
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/linux-router/default.nix b/pkgs/tools/networking/linux-router/default.nix
> @@ -0,0 +1,89 @@
> +# SOURCE: https://github.com/NixOS/nixpkgs/pull/92787/files
> +
> +{ stdenv, lib, fetchFromGitHub, makeWrapper
> +
> +# Dependencies
> +, bash , procps , iproute2 , dnsmasq , iptables
> +
> +# WiFi hotspot dependencies

Can you please place each of these optional packages below their respective `use*` (this is common practice).
