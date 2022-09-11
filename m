From: "LazyGeniusMan" <LazyGeniusMan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fusuma: 1.3.0 -> 2.4.1
Date: Sun, 11 Sep 2022 00:34:27 +0000
Message-ID: <190696.rc967719889@nixpkgs.nixlore.dev>
In-Reply-To: <190696.rc967684107@nixpkgs.nixlore.dev>
References: <190696@nixpkgs.nixlore.dev> <190696.rc967684107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190696#discussion_r967719889
X-GitHub-Login: LazyGeniusMan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fusuma/Gemfile b/pkgs/tools/inputmethods/fusuma/Gemfile
> @@ -1,2 +1,2 @@
>  source 'https://rubygems.org'
> -gem "fusuma"
> +gem 'fusuma', '2.4.1'

Did you mean `nixpkgs-update` ? I tried it both from `NixOS/nixpkgs` master branch (current, without version in `Gemfile`) and my fork (PR,with version in `Gemfile`) gave the same error:
```
> nixpkgs-update update "fusuma 1.3.0 2.4.1"
nixpkgs-update: Maybe.fromJust: Nothing
CallStack (from HasCallStack):
  error, called at libraries/base/Data/Maybe.hs:148:21 in base:Data.Maybe
  fromJust, called at src/Utils.hs:306:12 in nixpkgs-update-0.4.0-1LZpx5N2l6q8e22qNSkACg:Utils
```
