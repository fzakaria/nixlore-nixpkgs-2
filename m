From: "nicknovitski" <nicknovitski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Remove Ruby 2.5
Date: Tue, 02 Feb 2021 18:47:07 +0000
Message-ID: <111662.rc568846215@nixpkgs.nixlore.dev>
In-Reply-To: <111662.rc568742297@nixpkgs.nixlore.dev>
References: <111662@nixpkgs.nixlore.dev> <111662.rc568742297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111662#discussion_r568846215
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -563,7 +563,6 @@ mapAliases ({
>    ruby_2_3 = throw "ruby_2_3 was deprecated on 2019-09-06: use a newer version of ruby";
>    ruby_2_4_3 = throw "ruby_2_4_3 was deprecated on 2018-02-13: use a newer version of ruby";
>    ruby_2_4 = throw "ruby_2_4 was deprecated in 2019-12: use a newer version of ruby";
> -  ruby_2_5_0 = throw "ruby_2_5_0 was deprecated on 2018-02-13: use a newer version of ruby";

Oh, of course, I wasn't thinking.

Should I add similar deprecation error lines to this file for `ruby_2_5` and `rubyPackages_2_5`?
