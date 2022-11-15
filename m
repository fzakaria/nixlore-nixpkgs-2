From: "f2k1de" <f2k1de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Importing emojis into Mastodon using tootctl not working due missing dependency
Date: Tue, 15 Nov 2022 07:33:28 +0000
Message-ID: <201294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201294
X-GitHub-Login: f2k1de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Importing emojis into Mastodon [should be possible using tootctl](https://docs.joinmastodon.org/admin/tootctl/#emoji)

### Steps To Reproduce
Steps to reproduce the behavior:
```
[mastodon@mastodon:]$ mastodon-env tootctl emoji import emoji.tar.gz --category CategoryName
/nix/store/z3kdmlgjj4vnj5hrr3jc7ns5yfg1f679-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/kt-paperclip-7.1.1/lib/paperclip/geometry_detector_factory.rb:42:in `raise_because_imagemagick_missing': Could not run the `identify` command. Please install ImageMagick. (Paperclip::Errors::CommandNotFoundError)
```
### Expected behavior
The emojis are imported without an error

### Notify maintainers

@petabyteboy @happy-river @erictapen @izorkin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.76, NixOS, 22.05 (Quokka), 22.05.20221111.cb8d3fe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/etc/src/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201294
