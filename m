From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: remove invalid `--database-table-prefix` option
Date: Sat, 28 Aug 2021 12:45:41 +0000
Message-ID: <135946.c907621753@nixpkgs.nixlore.dev>
In-Reply-To: <135946@nixpkgs.nixlore.dev>
References: <135946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135946#issuecomment-907621753
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Leaving an option that does nothing will probably be confusing and potentially misleading.

Well the feature works perfectly fine (as demonstrated by the test) because the option in `override.config.php` still exists.
