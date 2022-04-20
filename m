From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pulseaudio: enable advanced bluetooth codecs
Date: Wed, 20 Apr 2022 23:51:04 +0000
Message-ID: <168012.rc854657421@nixpkgs.nixlore.dev>
In-Reply-To: <168012.rc854656202@nixpkgs.nixlore.dev>
References: <168012@nixpkgs.nixlore.dev> <168012.rc854656202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168012#discussion_r854657421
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

It might or might not be relevant, depending on the markdown flavor used. Github-flavored markdown for example is dropping this trailing-whitespace feature intentionally, so warnings might be appropriate there.
I do know though that the markdown variant used for nixos docs cares about trailing whitespace.
