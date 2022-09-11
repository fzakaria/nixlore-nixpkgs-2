From: "LazyGeniusMan" <LazyGeniusMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fusuma: 1.3.0 -> 2.4.1
Date: Sun, 11 Sep 2022 01:59:19 +0000
Message-ID: <190696.rc967737743@nixpkgs.nixlore.dev>
In-Reply-To: <190696.rc967684107@nixpkgs.nixlore.dev>
References: <190696@nixpkgs.nixlore.dev> <190696.rc967684107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190696#discussion_r967737743
X-GitHub-Login: LazyGeniusMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fusuma/Gemfile b/pkgs/tools/inputmethods/fusuma/Gemfile
> @@ -1,2 +1,2 @@
>  source 'https://rubygems.org'
> -gem "fusuma"
> +gem 'fusuma', '2.4.1'

if you mean running `bundler update` it wont update because it's hardcoded, I'll revert the `Gemfile`
