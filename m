From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pulseaudio: enable advanced bluetooth codecs
Date: Wed, 20 Apr 2022 23:59:28 +0000
Message-ID: <168012.rc854660655@nixpkgs.nixlore.dev>
In-Reply-To: <168012.rc854656202@nixpkgs.nixlore.dev>
References: <168012@nixpkgs.nixlore.dev> <168012.rc854656202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168012#discussion_r854660655
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.editorconfig b/.editorconfig
> @@ -80,3 +80,8 @@ trim_trailing_whitespace = unset
>  
>  [pkgs/tools/misc/timidity/timidity.cfg]
>  trim_trailing_whitespace = unset
> +
> +# trailing whitespace is an actual syntax element of classic Markdown/
> +# CommonMark to enforce a line break
> +[nixos/doc/**.md]

Fine, let's make it general then until someone using GitHub flavored markdown complains about it
¯\\_(ツ)_/¯
