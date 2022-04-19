From: "mykiwi" <mykiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: PHP composer question
Date: Tue, 19 Apr 2022 20:57:18 +0000
Message-ID: <169363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169363
X-GitHub-Login: mykiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I'm opening this issue because I'm wondering why `composer.phar` is not directly accessible in the `PATH`?
Sorry if this is a dumb question, I'm starting with Nix.

```
$ whereis composer
composer: /nix/store/grm58racabmyxakvp1axlb4r6b8icvfj-php-composer-2.2.6/bin/composer

$ tree /nix/store/grm58racabmyxakvp1axlb4r6b8icvfj-php-composer-2.2.6/
/nix/store/grm58racabmyxakvp1axlb4r6b8icvfj-php-composer-2.2.6
├── bin
│   └── composer
└── libexec
    └── composer
        └── composer.phar
```


Relevant links:
- symfony-cli/symfony-cli#132

CC:
- PHP maintainers: @aanderse @drupol @etu @globin @ma27 @talyz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/169363
