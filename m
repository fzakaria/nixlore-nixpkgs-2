From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] php: bump packages
Date: Wed, 21 Dec 2022 11:59:26 +0000
Message-ID: <207092.c1361225797@nixpkgs.nixlore.dev>
In-Reply-To: <207092@nixpkgs.nixlore.dev>
References: <207092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207092#issuecomment-1361225797
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Grumphp hasn't been updated to its latest version since the `.phar` file is not available in the release assets.

I already ping the Grumphp's author @veewee on Mastodon, I guess we will have news about that soon. 

Note: We could use https://github.com/phpro/grumphp-shim in the `src` and get the `.phar` from there as well.
