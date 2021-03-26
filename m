From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraforming: init at 0.18.0
Date: Fri, 26 Mar 2021 23:55:08 +0000
Message-ID: <117731.rc602636142@nixpkgs.nixlore.dev>
In-Reply-To: <117731.patch.9ea1c7e1eef2@nixpkgs.nixlore.dev>
References: <117731@nixpkgs.nixlore.dev> <117731.patch.9ea1c7e1eef2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117731#discussion_r602636142
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraforming/Gemfile b/pkgs/applications/networking/cluster/terraforming/Gemfile
> @@ -0,0 +1,3 @@
> +source "https://rubygems.org"
> +
> +gem 'terraforming'

Ideally we would pin this gem to make the lockfile more reproducible.
