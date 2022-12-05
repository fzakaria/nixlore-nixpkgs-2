From: "vivlim" <vivlim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: Allow configuring sidekiq processes
Date: Mon, 05 Dec 2022 23:02:29 +0000
Message-ID: <202408.rc1040193360@nixpkgs.nixlore.dev>
In-Reply-To: <202408.rc1039901320@nixpkgs.nixlore.dev>
References: <202408@nixpkgs.nixlore.dev> <202408.rc1039901320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202408#discussion_r1040193360
X-GitHub-Login: vivlim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
> @@ -190,12 +223,53 @@ in {
> [...]
> +        default = {
> +          all = {
> +            jobClasses = [ ];
> +            threads = null;
> +          };
> +        };
> +        example = {
> +          all = {

`all` is a label I made up because the way I structured this, I needed to label the default *something* and thought this was reasonable. I'm open to suggestions and possibly the complexity of figuring out how to create an un-labelled unit by default, if you want
