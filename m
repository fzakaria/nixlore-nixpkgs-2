From: "pdg137" <pdg137@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discourse: update to 3.0.1, update plugins and mail-receiver to latest versions
Date: Wed, 08 Feb 2023 17:26:04 +0000
Message-ID: <215244.rc1100463686@nixpkgs.nixlore.dev>
In-Reply-To: <215244.rc1099822410@nixpkgs.nixlore.dev>
References: <215244@nixpkgs.nixlore.dev> <215244.rc1099822410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215244#discussion_r1100463686
X-GitHub-Login: pdg137
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/discourse/rubyEnv/gemset.nix b/pkgs/servers/web-apps/discourse/rubyEnv/gemset.nix
> @@ -1367,15 +1292,15 @@
>      version = "2.5.8";
>    };
>    nokogiri = {
> -    dependencies = ["mini_portile2" "racc"];
> +    dependencies = ["racc"];

Thanks! That worked great. There's still also the problem of it getting the wrong hash, but that's easy enough to fix.
