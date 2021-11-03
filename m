From: "maelp" <maelp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fastlane on osX
Date: Wed, 03 Nov 2021 15:31:25 +0000
Message-ID: <144471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144471
X-GitHub-Login: maelp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I can install fastlane, but when using it, it tries to modify the `Gemfile` and fails

### Steps To Reproduce
Steps to reproduce the behavior:
1. got to a `src-cordova/platforms/ios` path
2. run `fastlane` and follow instructions

### Expected behavior
It should setup fastlane

### Screenshots
```
[16:28:21]: Installing dependencies for you...
[16:28:21]: $ bundle update
You are trying to install in deployment mode after changing
your Gemfile. Run `bundle install` elsewhere and add the
updated
../../../../../../../../../nix/store/48iapb2c1sxddn905lm8vz7npj4dnz0c-gemfile-and-lockfile/Gemfile.lock
to version control.

If this is a development machine, remove the
/nix/store/48iapb2c1sxddn905lm8vz7npj4dnz0c-gemfile-and-lockfile/Gemfile freeze
by running ``.

Bundler is unlocking

You have added to the Gemfile:
* source: rubygems repository https://rubygems.org/ or installed locally
* fastlane
```

### Additional context
Running on osX

### Notify maintainers
@peterromfeldhk 
@nicknovitski 
@shahrukh330 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 20.6.0, macOS 10.16`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.15`
 - channels(primet): `"home-manager-21.05"`
 - channels(root): `"darwin, home-manager-21.05, nixpkgs-21.11pre320922.ee084c02040"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/144471
