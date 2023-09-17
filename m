From: "ngkz" <ngkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OneGadget is broken
Date: Sun, 17 Sep 2023 09:34:31 +0000
Message-ID: <255628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255628
X-GitHub-Login: ngkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
$ one_gadget
/nix/store/cjmlbffwifr1sw765gn1ypyfh2bpjbvz-ruby3.1.4-elftools-1.1.0/lib/ruby/gems/3.1.0/gems/elftools-1.1.0/lib/elftools/structs.rb:28:in `new': wrong number of arguments (given 1, expected 0) (ArgumentError)
	from /nix/store/wxc8srw97v2zz4lqrp6ckz59xcvhlln0-ruby3.1.4-bindata-2.4.4/lib/ruby/gems/3.1.0/gems/bindata-2.4.4/lib/bindata/dsl.rb:286:in `block in override_new_in_class'
	from /nix/store/wxc8srw97v2zz4lqrp6ckz59xcvhlln0-ruby3.1.4-bindata-2.4.4/lib/ruby/gems/3.1.0/gems/bindata-2.4.4/lib/bindata/dsl.rb:283:in `block in override_new_in_class'
	from /nix/store/cjmlbffwifr1sw765gn1ypyfh2bpjbvz-ruby3.1.4-elftools-1.1.0/lib/ruby/gems/3.1.0/gems/elftools-1.1.0/lib/elftools/note.rb:17:in `<module:Note>'
	from /nix/store/cjmlbffwifr1sw765gn1ypyfh2bpjbvz-ruby3.1.4-elftools-1.1.0/lib/ruby/gems/3.1.0/gems/elftools-1.1.0/lib/elftools/note.rb:13:in `<module:ELFTools>'
	from /nix/store/cjmlbffwifr1sw765gn1ypyfh2bpjbvz-ruby3.1.4-elftools-1.1.0/lib/ruby/gems/3.1.0/gems/elftools-1.1.0/lib/elftools/note.rb:4:in `<top (required)>'
	from <internal:/nix/store/v001jk4sximy2fn9c704dj64a2vwfxsm-ruby-3.1.4/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from <internal:/nix/store/v001jk4sximy2fn9c704dj64a2vwfxsm-ruby-3.1.4/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from /nix/store/cjmlbffwifr1sw765gn1ypyfh2bpjbvz-ruby3.1.4-elftools-1.1.0/lib/ruby/gems/3.1.0/gems/elftools-1.1.0/lib/elftools/sections/note_section.rb:1:in `<top (required)>'
	from <internal:/nix/store/v001jk4sximy2fn9c704dj64a2vwfxsm-ruby-3.1.4/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from <internal:/nix/store/v001jk4sximy2fn9c704dj64a2vwfxsm-ruby-3.1.4/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from /nix/store/cjmlbffwifr1sw765gn1ypyfh2bpjbvz-ruby3.1.4-elftools-1.1.0/lib/ruby/gems/3.1.0/gems/elftools-1.1.0/lib/elftools/sections/sections.rb:6:in `<top (required)>'
	from <internal:/nix/store/v001jk4sximy2fn9c704dj64a2vwfxsm-ruby-3.1.4/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from <internal:/nix/store/v001jk4sximy2fn9c704dj64a2vwfxsm-ruby-3.1.4/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from /nix/store/cjmlbffwifr1sw765gn1ypyfh2bpjbvz-ruby3.1.4-elftools-1.1.0/lib/ruby/gems/3.1.0/gems/elftools-1.1.0/lib/elftools/elf_file.rb:4:in `<top (required)>'
	from <internal:/nix/store/v001jk4sximy2fn9c704dj64a2vwfxsm-ruby-3.1.4/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from <internal:/nix/store/v001jk4sximy2fn9c704dj64a2vwfxsm-ruby-3.1.4/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from /nix/store/cjmlbffwifr1sw765gn1ypyfh2bpjbvz-ruby3.1.4-elftools-1.1.0/lib/ruby/gems/3.1.0/gems/elftools-1.1.0/lib/elftools.rb:2:in `<top (required)>'
	from <internal:/nix/store/v001jk4sximy2fn9c704dj64a2vwfxsm-ruby-3.1.4/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from <internal:/nix/store/v001jk4sximy2fn9c704dj64a2vwfxsm-ruby-3.1.4/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from /nix/store/5dn18yjwdbzdwga4wy4lmvqsr3k4yw6b-ruby3.1.4-one_gadget-1.7.2/lib/ruby/gems/3.1.0/gems/one_gadget-1.7.2/lib/one_gadget/helper.rb:8:in `<top (required)>'
	from <internal:/nix/store/v001jk4sximy2fn9c704dj64a2vwfxsm-ruby-3.1.4/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from <internal:/nix/store/v001jk4sximy2fn9c704dj64a2vwfxsm-ruby-3.1.4/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from /nix/store/5dn18yjwdbzdwga4wy4lmvqsr3k4yw6b-ruby3.1.4-one_gadget-1.7.2/lib/ruby/gems/3.1.0/gems/one_gadget-1.7.2/lib/one_gadget/logger.rb:5:in `<top (required)>'
	from <internal:/nix/store/v001jk4sximy2fn9c704dj64a2vwfxsm-ruby-3.1.4/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from <internal:/nix/store/v001jk4sximy2fn9c704dj64a2vwfxsm-ruby-3.1.4/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from /nix/store/5dn18yjwdbzdwga4wy4lmvqsr3k4yw6b-ruby3.1.4-one_gadget-1.7.2/lib/ruby/gems/3.1.0/gems/one_gadget-1.7.2/lib/one_gadget/cli.rb:5:in `<top (required)>'
	from <internal:/nix/store/v001jk4sximy2fn9c704dj64a2vwfxsm-ruby-3.1.4/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from <internal:/nix/store/v001jk4sximy2fn9c704dj64a2vwfxsm-ruby-3.1.4/lib/ruby/3.1.0/rubygems/core_ext/kernel_require.rb>:37:in `require'
	from /nix/store/45xjfq6477jyznxrpzr49ivlyidx7kp4-one_gadget-1.7.2/lib/ruby/gems/3.1.0/gems/one_gadget-1.7.2/bin/one_gadget:4:in `<top (required)>'
	from /run/current-system/sw/bin/one_gadget:35:in `load'
	from /run/current-system/sw/bin/one_gadget:35:in `<main>'
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. start one_gadget

### Expected behavior
OneGadget works without error

### Notify maintainers
@artemist
@nicknovitski

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
$ nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.52, NixOS, 23.05 (Stoat), 23.05.20230915.360a7d3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/store/zxh6mqr25a59giy1a0ca37njv92lv9hy-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255628
