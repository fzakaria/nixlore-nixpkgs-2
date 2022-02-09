From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] chef-dk: install all binaries
Date: Wed, 09 Feb 2022 23:11:39 +0000
Message-ID: <158832.r878160257@nixpkgs.nixlore.dev>
In-Reply-To: <158832@nixpkgs.nixlore.dev>
References: <158832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158832#pullrequestreview-878160257
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 158832` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- chefdk
```session
$ ls ./results/chefdk/bin/
berks    chef        chef-zero  erubis          foodcritic    httpclient  ldiff           ohai   pry     rake     ruby-parse    rwinrmcp  tt
bundle   chef-cli    coderay    fauxhai         generate-api  kitchen     mixlib-install  pirb   racc    rspec    ruby-rewrite  setup
bundler  chef-vault  console    ffi-yajl-bench  htmldiff      knife       nokogiri        pruby  rackup  rubocop  rwinrm        thor

$ ./results/chefdk/bin/chef-cli --version
Chef CLI version: 3.1.1
```

Reviewed-by: c0bw3b <c0bw3b@users.noreply.github.com>
