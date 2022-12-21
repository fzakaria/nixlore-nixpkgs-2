From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] php: bump packages
Date: Wed, 21 Dec 2022 12:12:16 +0000
Message-ID: <207092.c1361238309@nixpkgs.nixlore.dev>
In-Reply-To: <207092@nixpkgs.nixlore.dev>
References: <207092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207092#issuecomment-1361238309
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Grumphp hasn't been updated to its latest version since the `.phar` file is not available in the release assets.
> 
> I already ping the Grumphp's author @veewee on Mastodon, I guess we will have news about that soon.
> 
> Note: We could use https://github.com/phpro/grumphp-shim in the `src` and get the `.phar` from there as well.

In the end, I switched Grumphp's src to https://github.com/phpro/grumphp-shim so we have the certitude that upgrading won't be a problem in the future.

![image](https://user-images.githubusercontent.com/252042/208902621-6b8167ce-20b8-4ebf-8411-c03263d53b34.png)
