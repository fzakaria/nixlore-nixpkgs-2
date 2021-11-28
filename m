From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pru: init at 0.2.1
Date: Sun, 28 Nov 2021 05:32:25 +0000
Message-ID: <147653.c980843177@nixpkgs.nixlore.dev>
In-Reply-To: <147653@nixpkgs.nixlore.dev>
References: <147653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147653#issuecomment-980843177
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please, Ruby people: test this package!
```
Traceback (most recent call last):
	3: from ./result_new-pru-pru/bin/pru:19:in `<main>'
	2: from /nix/store/wqxpaf6f373n5nrhdxf6k05h7ya75k3y-bundler-2.2.24/lib/ruby/gems/2.7.0/gems/bundler-2.2.24/lib/bundler.rb:149:in `setup'
	1: from /nix/store/wqxpaf6f373n5nrhdxf6k05h7ya75k3y-bundler-2.2.24/lib/ruby/gems/2.7.0/gems/bundler-2.2.24/lib/bundler/runtime.rb:13:in `setup'
/nix/store/wqxpaf6f373n5nrhdxf6k05h7ya75k3y-bundler-2.2.24/lib/ruby/gems/2.7.0/gems/bundler-2.2.24/lib/bundler/definition.rb:426:in `ensure_equivalent_gemfile_and_lockfile': You are trying to install in deployment mode after changing (Bundler::ProductionError)
your Gemfile. Run `bundle install` elsewhere and add the
updated ../../nix/store/mysfi2mp67q66d5xz4gps1zmnibsvn5b-gemfile-and-lockfile/Gemfile.lock to version control.

If this is a development machine, remove the /nix/store/mysfi2mp67q66d5xz4gps1zmnibsvn5b-gemfile-and-lockfile/Gemfile freeze 
by running ``.

The list of sources changed

You have added to the Gemfile:
* source: locally installed gems

```
