From: "illustris" <illustris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/druid: init module and package
Date: Fri, 17 Mar 2023 06:16:06 +0000
Message-ID: <219942.rc1139809392@nixpkgs.nixlore.dev>
In-Reply-To: <219942.r1345332310@nixpkgs.nixlore.dev>
References: <219942@nixpkgs.nixlore.dev> <219942.r1345332310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219942#discussion_r1139809392
X-GitHub-Login: illustris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/druid/with_hdfs.nix b/nixos/tests/druid/with_hdfs.nix
> @@ -0,0 +1,277 @@
> [...]
> +        inherit package;
> +        hdfs.datanode = {
> +          enable = true;
> +          openFirewall = true;
> +          #dataDirs = [{
> +          #  type = "DISK";
> +          #  path = "/tmp/dn1";
> +          #}];

remove if not needed
