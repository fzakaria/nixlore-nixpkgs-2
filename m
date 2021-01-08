From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anystyle-cli: Init at 1.3.10
Date: Fri, 08 Jan 2021 11:11:43 +0000
Message-ID: <96186.rc553883912@nixpkgs.nixlore.dev>
In-Reply-To: <96186.rc552642235@nixpkgs.nixlore.dev>
References: <96186@nixpkgs.nixlore.dev> <96186.rc552642235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96186#discussion_r553883912
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/anystyle-cli/Gemfile b/pkgs/tools/misc/anystyle-cli/Gemfile
> @@ -0,0 +1,37 @@
> [...]
> +	gem 'gnuplot', require: false
> +end
> +
> +group :extra do
> +	gem 'lmdb'
> +  gem 'redis'
> +  gem 'redis-namespace'
> +  gem 'yard'

Fixed.
