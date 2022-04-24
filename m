From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redmine: 4.2.4 -> 4.2.5
Date: Sun, 24 Apr 2022 01:15:08 +0000
Message-ID: <170025.rc857050982@nixpkgs.nixlore.dev>
In-Reply-To: <170025.patch.21458a47a5dd@nixpkgs.nixlore.dev>
References: <170025@nixpkgs.nixlore.dev> <170025.patch.21458a47a5dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170025#discussion_r857050982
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

Are you seeing this too?
```
error: hash mismatch in fixed-output derivation '/nix/store/1h2cfzdd32rhvnlwkq16z84rc525rri9-nokogiri-1.11.7.gem.drv':
         specified: sha256-etl0Hnov7h/7SksuILAOh5ksnv2Wn1V8o7g/smU7m/w=
            got:    sha256-SXapyeeWUn1R3GwxG5vZOgIz9qeWKg9WmqXHgkYYNu8=

```
