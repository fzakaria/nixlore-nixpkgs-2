From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gemstash: init at 2.1.0
Date: Fri, 15 Jul 2022 08:18:05 +0000
Message-ID: <162823.c1185298776@nixpkgs.nixlore.dev>
In-Reply-To: <162823@nixpkgs.nixlore.dev>
References: <162823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162823#issuecomment-1185298776
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-162823-1]$ ./results/gemstash/bin/gemstash start
Starting gemstash!

[alice@applePrincess:~/.cache/nixpkgs-review/pr-162823-1/test-gem]$ bundle config mirror.https://rubygems.org http://localhost:9292

[alice@applePrincess:~/.cache/nixpkgs-review/pr-162823-1/test-gem]$ cat Gemfile
source "https://rubygems.org"
gem "rubywarrior"

[alice@applePrincess:~/.cache/nixpkgs-review/pr-162823-1/test-gem]$ bundle install --path .bundle
[DEPRECATED] The `--path` flag is deprecated because it relies on being remembered across bundler invocations, which bundler will no longer do in future versions. Instead please use `bundle config set path '.bundle'`, and stop using this flag
Fetching gem metadata from http://localhost:9292/.
Resolving dependencies...
Using bundler 2.1.4
Fetching rubywarrior 0.1.3
Installing rubywarrior 0.1.3
Bundle complete! 1 Gemfile dependency, 2 gems now installed.
Bundled gems are installed into `./.bundle`
```

Looks good to me
