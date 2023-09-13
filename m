From: "PuercoPop" <PuercoPop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby-modules: Allow the user to specify files the Gemfile depends on
Date: Wed, 13 Sep 2023 04:51:49 +0000
Message-ID: <254658.c1716941228@nixpkgs.nixlore.dev>
In-Reply-To: <254658@nixpkgs.nixlore.dev>
References: <254658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254658#issuecomment-1716941228
X-GitHub-Login: PuercoPop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:facepalm:  forgot it would be hidden by default. I do see it, but the rackup command still fails due to not finding the file
```
nix-shell:~/src/nixpkgs-181693]$ rackup
/nix/store/7043wavssqdm49b2mravpgy18yabpcls-bundler-2.4.13/lib/ruby/gems/3.2.0/gems/bundler-2.4.13/lib/bundler/definition.rb:442:in `validate_ruby!': Your Ruby version is 3.2.2, but your Gemfile specified  (Bundler::RubyVersionMismatch)
	from /nix/store/7043wavssqdm49b2mravpgy18yabpcls-bundler-2.4.13/lib/ruby/gems/3.2.0/gems/bundler-2.4.13/lib/bundler/definition.rb:417:in `validate_runtime!'
	from /nix/store/7043wavssqdm49b2mravpgy18yabpcls-bundler-2.4.13/lib/ruby/gems/3.2.0/gems/bundler-2.4.13/lib/bundler.rb:156:in `setup'
	from /nix/store/llk0j0wccx01dj1amiqa87hcscg7si5k-gems/bin/rackup:33:in `<main>'
```
Maybe I'm misunderstanding what is going wrong? I'll dig into it
