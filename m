From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Mon, 20 Feb 2023 20:41:28 +0000
Message-ID: <217229.rc1112305172@nixpkgs.nixlore.dev>
In-Reply-To: <217229@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1112305172
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zigmod/default.nix b/pkgs/development/tools/zigmod/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +  deps = [
> +    {
> +      url = "https://gist.github.com/nektro/d468fea84f8217e4c26ee8fbeeea38cc";
> +      rev = "0911d65210fe14467fa73afd5b09d781a3995adc";
> +      sha256 = "sha256-G62R6rYd2NwMnayyuzZeMLOTb+LYOKeN7ithy8YYTwI=";
> +    }
> +    {
> +      url = "https://github.com/MasterQ32/zig-uri";

> NOTICE: THIS LIBRARY IS DEPRECATED!
>    This library is now part of zig std library, available as std.Uri since [87b2234](https://github.com/ziglang/zig/commit/87b223428a8953b6af9bea61ff4cc905821c0557).

The upstream is not even worried about using the Zig stdlib, but source-vendors an outdated, archived repo? Seriously?
