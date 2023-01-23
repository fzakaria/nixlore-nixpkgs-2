From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] n98-magerun: init at 2.3.0, n98-magerun2: init at 6.1.1
Date: Mon, 23 Jan 2023 20:04:07 +0000
Message-ID: <212296.c1400905525@nixpkgs.nixlore.dev>
In-Reply-To: <212296@nixpkgs.nixlore.dev>
References: <212296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212296#issuecomment-1400905525
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Thanks for redoing the PR, much appreciated.

As I wrote in my [last comment](https://github.com/NixOS/nixpkgs/pull/212249#issuecomment-1400343327), using the PHP sources here is useless since we cannot use `composer` while building it.
I think the best alternative "as-of-today" is to use the phar... and this is why it would be nice to have https://github.com/netz98/n98-magerun2/issues/1098.
