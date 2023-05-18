From: "megheaiulian" <megheaiulian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] redmine: 4.2.10 -> 5.0.5
Date: Thu, 18 May 2023 12:07:57 +0000
Message-ID: <232607.rc1197738723@nixpkgs.nixlore.dev>
In-Reply-To: <232607.patch.739e17c30668@nixpkgs.nixlore.dev>
References: <232607@nixpkgs.nixlore.dev> <232607.patch.739e17c30668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232607#discussion_r1197738723
X-GitHub-Login: megheaiulian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/redmine/Gemfile b/pkgs/applications/version-management/redmine/Gemfile
> @@ -34,54 +30,63 @@ gem 'tzinfo-data', platforms: [:mingw, :x64_mingw, :mswin]
> [...]
> +# Optional CommonMark support, not for JRuby
> +group :common_mark do
> +  gem "commonmarker", '~> 0.23.8'
> +  gem 'deckar01-task_list', '2.3.2'
> +end
> +
> +# webrick
> +gem 'webrick'

`webrick` no longer included by default. had to add it.
