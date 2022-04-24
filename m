From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redmine: 4.2.4 -> 4.2.5
Date: Sun, 24 Apr 2022 01:30:15 +0000
Message-ID: <170025.rc857051948@nixpkgs.nixlore.dev>
In-Reply-To: <170025.rc857050982@nixpkgs.nixlore.dev>
References: <170025@nixpkgs.nixlore.dev> <170025.rc857050982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170025#discussion_r857051948
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/redmine/gemset.nix b/pkgs/applications/version-management/redmine/gemset.nix
> @@ -405,12 +395,12 @@
> [...]
>    nokogiri = {
> -    dependencies = ["mini_portile2" "racc"];
> +    dependencies = ["racc"];
>      groups = ["default" "test"];
>      platforms = [];
>      source = {
>        remotes = ["https://rubygems.org"];
> -      sha256 = "1vrn31385ix5k9b0yalnlzv360isv6dincbcvi8psllnwz4sjxj9";

So why is `bundix` pulling the wrong hash... :thinking: I'll have to get back to this at some point. If you find anything please ping.
