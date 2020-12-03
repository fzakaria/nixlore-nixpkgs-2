From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.ftp: enable FTPS support
Date: Thu, 03 Dec 2020 18:11:15 +0000
Message-ID: <105808.c738187385@nixpkgs.nixlore.dev>
In-Reply-To: <105808@nixpkgs.nixlore.dev>
References: <105808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105808#issuecomment-738187385
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 105808` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- php80

  2 packages failed to build:

- drush
- php73

  11 packages built:

- adminer
- arcanist
- icingaweb2
- matomo
- matomo-beta
- nextcloud-news-updater
- phoronix-test-suite
- php (php74)
- qcachegrind
- wp-cli
- yle-dl

php errrors with
```
configure: error: Cannot find OpenSSL's <evp.h>
```
