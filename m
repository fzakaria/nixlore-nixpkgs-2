From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elk6: remove
Date: Tue, 04 Oct 2022 14:12:43 +0000
Message-ID: <194420.rc986922142@nixpkgs.nixlore.dev>
In-Reply-To: <194420.patch.3acb3d73ae12@nixpkgs.nixlore.dev>
References: <194420@nixpkgs.nixlore.dev> <194420.patch.3acb3d73ae12@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194420#discussion_r986922142
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -305,6 +305,7 @@ mapAliases ({
>    ec2_api_tools = ec2-api-tools; # Added 2021-10-08
>    ec2-utils = amazon-ec2-utils; # Added 2022-02-01
>  
> +  elasticsearch-oss = throw "elasticsearch-oss has been removed because nixpkgs currently only has the unfree version of elasticsearch7"; # Added 2022-10-04

Looks like there is no free variant anymore. Both elastic license and server side public license are unfree.

https://www.elastic.co/pricing/faq/licensing
