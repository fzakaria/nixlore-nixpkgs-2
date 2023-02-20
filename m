From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zigmod: init at 90
Date: Mon, 20 Feb 2023 20:33:49 +0000
Message-ID: <217229.rc1112302069@nixpkgs.nixlore.dev>
In-Reply-To: <217229.rc1112135011@nixpkgs.nixlore.dev>
References: <217229@nixpkgs.nixlore.dev> <217229.rc1112135011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217229#discussion_r1112302069
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/zigmod/default.nix b/pkgs/development/tools/zigmod/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +    }
> +    {
> +      url = "https://github.com/ziglibs/known-folders";
> +      rev = "24845b0103e611c108d6bc334231c464e699742c";
> +      sha256 = "sha256-xMgdOKwWqBmw7avcioqQQrrPU1MjzlBMtNjqPfOEtDQ=";
> +    }
> +    {
> +      url = "https://github.com/yaml/libyaml";

As I am seeing it, each of these filesets can be installed as an independent Nixpkgs package.
