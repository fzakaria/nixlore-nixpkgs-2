From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wpscan 3.8.19 crashes at startup
Date: Sun, 21 Nov 2021 01:21:27 +0000
Message-ID: <146826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146826
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
```
Traceback (most recent call last):
	6: from /nix/store/whasmak8l86lmfhjbrhv08rsdj6y1fjy-wpscan-3.8.19/bin/.wpscan-wrapped:19:in `<main>'
	5: from /nix/store/j68sj34yx1szr5hmblxvvyfs2vcyl3bi-bundler-2.2.24/lib/ruby/gems/2.7.0/gems/bundler-2.2.24/lib/bundler.rb:149:in `setup'
	4: from /nix/store/j68sj34yx1szr5hmblxvvyfs2vcyl3bi-bundler-2.2.24/lib/ruby/gems/2.7.0/gems/bundler-2.2.24/lib/bundler/runtime.rb:18:in `setup'
	3: from /nix/store/j68sj34yx1szr5hmblxvvyfs2vcyl3bi-bundler-2.2.24/lib/ruby/gems/2.7.0/gems/bundler-2.2.24/lib/bundler/definition.rb:244:in `specs_for'
	2: from /nix/store/j68sj34yx1szr5hmblxvvyfs2vcyl3bi-bundler-2.2.24/lib/ruby/gems/2.7.0/gems/bundler-2.2.24/lib/bundler/spec_set.rb:85:in `materialize'
	1: from /nix/store/j68sj34yx1szr5hmblxvvyfs2vcyl3bi-bundler-2.2.24/lib/ruby/gems/2.7.0/gems/bundler-2.2.24/lib/bundler/spec_set.rb:85:in `map!'
/nix/store/j68sj34yx1szr5hmblxvvyfs2vcyl3bi-bundler-2.2.24/lib/ruby/gems/2.7.0/gems/bundler-2.2.24/lib/bundler/spec_set.rb:90:in `block in materialize': Could not find nokogiri-1.12.4-x86_64-linux in any of the sources (Bundler::GemNotFound)
```
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `wpscan` from nixpkgs 17f73e226198a511a74a953758ceed6efdad9444
2. Run the `result/bin/wpscan` file

### Expected behavior
`wpscan` shouldn't crash.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@nyanloutre @manveru

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.76, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211108_7a71621`
 - nixpkgs: `/etc/nix-flake-channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  - wpscan
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146826
