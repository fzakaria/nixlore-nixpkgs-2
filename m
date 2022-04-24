From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redmine: 4.2.4 -> 4.2.5
Date: Sun, 24 Apr 2022 01:57:47 +0000
Message-ID: <170025.rc857053768@nixpkgs.nixlore.dev>
In-Reply-To: <170025.rc857050982@nixpkgs.nixlore.dev>
References: <170025@nixpkgs.nixlore.dev> <170025.rc857050982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170025#discussion_r857053768
X-GitHub-Login: felixsinger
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

The output of bundix says 1.11.7 is downloaded. So my guess is wrong.
```
path is '/nix/store/mix7sp02x07130wdc6rfyma3l9ndb0dc-nokogiri-1.11.7-x86_64-linux.gem'
1z4v7djv4gxqldy5b7wnzng2r6c71sq20bjb9bxizvigg8g79nbs => nokogiri-1.11.7-x86_64-linux.gem
```
