From: "juanibiapina" <juanibiapina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: Expose generic builder
Date: Wed, 29 Jun 2022 09:47:25 +0000
Message-ID: <173390.rc909429321@nixpkgs.nixlore.dev>
In-Reply-To: <173390.rc906800049@nixpkgs.nixlore.dev>
References: <173390@nixpkgs.nixlore.dev> <173390.rc906800049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173390#discussion_r909429321
X-GitHub-Login: juanibiapina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/default.nix b/pkgs/development/interpreters/ruby/default.nix
> @@ -256,6 +256,10 @@ let
>      ) args; in self;
>  
>  in {
> +  inherit rubyVersion;
> +
> +  rubyGenericBuilder = generic;

I've renamed them to `mkRubyVersion` and `mkRuby` (inspired by https://github.com/NixOS/nixpkgs/pull/55636). Let me know if you prefer `mkRubyGenericBuilder`.
