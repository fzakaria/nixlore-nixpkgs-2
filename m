From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: drush is broken, not compatible with any php version in nixpkgs
Date: Wed, 19 Jan 2022 18:15:33 +0000
Message-ID: <155690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155690
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I tried running `drush` in a Drupal website. It returned the following error:

```
Fatal error: Array and string offset access syntax with curly braces is no longer supported in /nix/store/dzc4vg5ngq1r0579b2sq3ihw1hs0389d-drush-6.1.0/src/includes/command.inc on line 749
```

This seems to have changed since PHP 7.4, and php73 has been dropped from nixpkgs due to the lack of upstream maintenance.

It seems our `drush` in nixpkgs also is heavily outdated. We might want to switch to Drush 8, which still is supported and should work with D6, D7, D8, according to their docs.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/155690
