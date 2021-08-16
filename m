From: "rileyinman" <rileyinman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim's :ruby is nonfunctional
Date: Mon, 16 Aug 2021 04:22:47 +0000
Message-ID: <91760.c899203387@nixpkgs.nixlore.dev>
In-Reply-To: <91760@nixpkgs.nixlore.dev>
References: <91760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91760#issuecomment-899203387
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Detailed system info:
 - system: `"x86_64-linux"`
 - host os: `Linux 5.13.6, NixOS, 21.05.2478.a445f582988 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.15`
 - channels(root): `"nixos-21.05.2478.a445f582988"`
 - channels(riley): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Nvim `:checkhealth` error:
```
## Ruby provider (optional)
  - INFO: Ruby: ruby 2.7.4p191 (2021-07-07) [x86_64-linux]
  - INFO: Host: /nix/store/578m770ixcg793hd5zgvqsif3692zpsz-neovim-0.4.4/bin/nvim-ruby
  - ERROR: Command error (job=9, exit code 1): `/nix/store/578m770ixcg793hd5zgvqsif3692zpsz-neovim-0.4.4/bin/nvim-ruby --version` (in '/home/riley')
    Output: /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:86:in `block in materialize': Could not find msgpack-1.2.6 in any of the sources (Bundler::GemNotFound)	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `map!'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `materialize'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/definition.rb:170:in `specs'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/definition.rb:237:in `specs_for'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/definition.rb:226:in `requested_specs'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:101:in `block in definition_method'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:20:in `setup'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler.rb:149:in `setup'	from /nix/store/578m770ixcg793hd5zgvqsif3692zpsz-neovim-0.4.4/bin/nvim-ruby:18:in `<main>'
    Stderr: /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:86:in `block in materialize': Could not find msgpack-1.2.6 in any of the sources (Bundler::GemNotFound)	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `map!'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/spec_set.rb:80:in `materialize'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/definition.rb:170:in `specs'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/definition.rb:237:in `specs_for'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/definition.rb:226:in `requested_specs'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:101:in `block in definition_method'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler/runtime.rb:20:in `setup'	from /nix/store/d6k3vhzln7nz2cg3sw4ra1xz9qgfs321-bundler-2.1.4/lib/ruby/gems/2.7.0/gems/bundler-2.1.4/lib/bundler.rb:149:in `setup'	from /nix/store/578m770ixcg793hd5zgvqsif3692zpsz-neovim-0.4.4/bin/nvim-ruby:18:in `<main>'
  - ERROR: Failed to run: /nix/store/578m770ixcg793hd5zgvqsif3692zpsz-neovim-0.4.4/bin/nvim-ruby --version
    - ADVICE:
      - Report this issue with the output of: 
      - /nix/store/578m770ixcg793hd5zgvqsif3692zpsz-neovim-0.4.4/bin/nvim-ruby --version
```
