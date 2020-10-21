From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/top-level/aliases.nix: improve error messages
Date: Wed, 21 Oct 2020 11:13:32 +0000
Message-ID: <101174.rc509192050@nixpkgs.nixlore.dev>
In-Reply-To: <101174.rc509111188@nixpkgs.nixlore.dev>
References: <101174@nixpkgs.nixlore.dev> <101174.rc509111188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101174#discussion_r509192050
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -483,16 +483,16 @@ mapAliases ({
> [...]
> +  ruby_2_2_9 = throw "ruby_2_2_9 was deprecated in 2018-0213: use a newer version of ruby";
> +  ruby_2_3_6 = throw "ruby_2_3_6 was deprecated in 2018-0213: use a newer version of ruby";
> +  ruby_2_3 = throw "ruby_2_3 was deprecated in 2019-09-06: use a newer version of ruby";
> +  ruby_2_4_3 = throw "ruby_2_4_3 was deprecated in 2018-0213: use a newer version of ruby";
> +  ruby_2_4 = throw "ruby_2_4 was deprecated in 2019-12: use a newer version of ruby";
> +  ruby_2_5_0 = throw "ruby_2_5_0 was deprecated in 2018-0213: use a newer version of ruby";
> +  rubyPackages_2_4 = throw "rubyPackages_2_4 was deprecated in 2019-12: use a newer version of rubyPackages instead";
> +  rubygems = throw "rubygems was deprecated in 2016-03-02: rubygems is now bundled with ruby";

fixed, thanks!
