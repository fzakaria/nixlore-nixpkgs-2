From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tools/networking: replace name with pname&version
Date: Wed, 04 Aug 2021 19:16:31 +0000
Message-ID: <132341.c892908271@nixpkgs.nixlore.dev>
In-Reply-To: <132341@nixpkgs.nixlore.dev>
References: <132341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132341#issuecomment-892908271
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failed builds seem to mostly be also broken in master, like drush and prayer. virtualbox is not broken.

```
[davidak@gaming:~/code/nixpkgs]$ nix run nixpkgs.hydra-check -c hydra-check drush
[16 copied (56.7 MiB), 12.1 MiB DL]
Build Status for nixpkgs.drush.x86_64-linux on unstable
✖ (Dependency failed) drush-6.1.0 from 2021-07-29 - https://hydra.nixos.org/build/149008609

Last Builds:
✖ (Dependency failed) drush-6.1.0 from 2021-07-23 - https://hydra.nixos.org/build/148445739
✖ (Dependency failed) drush-6.1.0 from 2021-07-21 - https://hydra.nixos.org/build/148277736
✖ (Dependency failed) drush-6.1.0 from 2021-07-20 - https://hydra.nixos.org/build/148087103
✔ drush-6.1.0 from 2021-07-06 - https://hydra.nixos.org/build/147217399
✔ drush-6.1.0 from 2021-07-02 - https://hydra.nixos.org/build/146832409
✔ drush-6.1.0 from 2021-06-26 - https://hydra.nixos.org/build/146494290
```

@Stunkymonkey can you rebase and fix the merge conflict? I think we can merge it then.
