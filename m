From: "rafaelsgirao" <rafaelsgirao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zsteg package is broken
Date: Mon, 25 Sep 2023 13:27:50 +0000
Message-ID: <257261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257261
X-GitHub-Login: rafaelsgirao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. ... Source the zsteg package into your environment (e.g `nix shell nixpkgs#zsteg` )
2. ... Run zsteg command in a terminal
3. ... A ruby error should pop up

### Expected behavior
A clear and concise description of what you expected to happen
zsteg command should work

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.
Here's the output of running zsteg without any additional parameters:
```console
❯ zsteg
<internal:/nix/store/gzyi8p01ra9mqh4wyx2rqa8kyf68xamy-ruby-3.1.4/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:37:in `require': cannot load such file -- prime (LoadError)
	from <internal:/nix/store/gzyi8p01ra9mqh4wyx2rqa8kyf68xamy-ruby-3.1.4/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from /nix/store/n9dwadza7br2yyb483ycd5ipcg05zsmq-ruby3.1.4-zsteg-0.2.2/lib/ruby/gems/3.1.0/gems/zsteg-0.2.2/lib/zsteg/extractor.rb:1:in `<top (required)>'
	from <internal:/nix/store/gzyi8p01ra9mqh4wyx2rqa8kyf68xamy-ruby-3.1.4/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from <internal:/nix/store/gzyi8p01ra9mqh4wyx2rqa8kyf68xamy-ruby-3.1.4/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from /nix/store/fq41mppvk6xwqvw582i595cknrkghlyn-zsteg-0.2.2/lib/ruby/gems/3.1.0/gems/zsteg-0.2.2/lib/zsteg.rb:6:in `<top (required)>'
	from <internal:/nix/store/gzyi8p01ra9mqh4wyx2rqa8kyf68xamy-ruby-3.1.4/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from <internal:/nix/store/gzyi8p01ra9mqh4wyx2rqa8kyf68xamy-ruby-3.1.4/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from /nix/store/fq41mppvk6xwqvw582i595cknrkghlyn-zsteg-0.2.2/lib/ruby/gems/3.1.0/gems/zsteg-0.2.2/bin/zsteg:6:in `<top (required)>'
	from /nix/store/fsnhr62vn0zx2gqi1v3hmvsh74v82pqc-zsteg-0.2.2/bin/zsteg:35:in `load'
	from /nix/store/fsnhr62vn0zx2gqi1v3hmvsh74v82pqc-zsteg-0.2.2/bin/zsteg:35:in `<main>'
```
### Notify maintainers

@applePrincess

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
✦ ❯ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.44, NixOS, 23.05 (Stoat), 23.05.20230810.18784aa`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-22.11"`
 - channels(rg): `"nixos-22.11"`
 - nixpkgs: `/etc/channels/nixpkgs`

~ took 11s 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/257261
