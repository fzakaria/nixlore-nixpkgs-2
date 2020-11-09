From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: Make it possible for it to not reference cc at all
Date: Mon, 09 Nov 2020 02:04:08 +0000
Message-ID: <90151.rc519516603@nixpkgs.nixlore.dev>
In-Reply-To: <90151.patch.9db44f61a78a@nixpkgs.nixlore.dev>
References: <90151@nixpkgs.nixlore.dev> <90151.patch.9db44f61a78a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90151#discussion_r519516603
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -491,16 +491,17 @@ mapAliases ({
> [...]
> +  ruby_2_2_9 = throw "deprecated 2018-0213: use a newer version of ruby";
> +  ruby_2_3_6 = throw "deprecated 2018-0213: use a newer version of ruby";
> +  ruby_2_3 = throw "deprecated 2019-09-06: use a newer version of ruby";
> +  ruby_2_4_3 = throw "deprecated 2018-0213: use a newer version of ruby";
> +  ruby_2_4 = throw "deprecated 2019-12: use a newer version of ruby";
> +  ruby_2_5_0 = throw "deprecated 2018-0213: use a newer version of ruby";
> +  rubyPackages_2_4 = throw "deprecated 2019-12: use a newer version of rubyPackages instead";
> +  rubygems = throw "deprecated 2016-03-02: rubygems is now bundled with ruby";

I think this is a rebase accident
