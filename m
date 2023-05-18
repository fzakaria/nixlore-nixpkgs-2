From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redmine: 4.2.10 -> 5.0.5
Date: Thu, 18 May 2023 12:08:17 +0000
Message-ID: <232607.rc1197739035@nixpkgs.nixlore.dev>
In-Reply-To: <232607.patch.739e17c30668@nixpkgs.nixlore.dev>
References: <232607@nixpkgs.nixlore.dev> <232607.patch.739e17c30668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232607#discussion_r1197739035
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/redmine/Gemfile b/pkgs/applications/version-management/redmine/Gemfile
> @@ -34,54 +30,63 @@ gem 'tzinfo-data', platforms: [:mingw, :x64_mingw, :mswin]
> [...]
>  group :test do
>    gem "rails-dom-testing"
> -  gem 'mocha', (Gem.ruby_version < Gem::Version.new('2.7.0') ? ['>= 1.4.0', '< 2.0.0'] : '>= 1.4.0')
> -  gem 'simplecov', '~> 0.18.5', :require => false
> -  gem "ffi", platforms: [:mingw, :x64_mingw, :mswin]
> +  gem 'mocha', '>= 1.4.0'
> +  gem 'simplecov', '~> 0.22.0', :require => false
> +  gem "ffi", platforms: [:mri, :mingw, :x64_mingw, :mswin]

use native ffi.
