From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n98-magerun: init at 2.3.0, n98-magerun2: init at 6.1.1
Date: Tue, 24 Jan 2023 20:14:09 +0000
Message-ID: <212296.c1402569759@nixpkgs.nixlore.dev>
In-Reply-To: <212296@nixpkgs.nixlore.dev>
References: <212296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212296#issuecomment-1402569759
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @cmuench, I succeeded to verify the PHAR locally by doing:

1. `wget https://files.magerun.net/n98-magerun-latest.phar`
2. `wget https://files.magerun.net/n98-magerun-latest.phar.asc`
3. `gpg --keyid-format long --list-options show-keyring n98-magerun-latest.phar.asc`
