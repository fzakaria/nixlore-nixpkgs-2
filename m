From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.mapAttrs': fix example
Date: Mon, 16 Jan 2023 08:34:37 +0000
Message-ID: <210995.c1383666255@nixpkgs.nixlore.dev>
In-Reply-To: <210995@nixpkgs.nixlore.dev>
References: <210995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210995#issuecomment-1383666255
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> what's wrong with the example that needs fixing?

* Current example is not consistent with `mapAttrs` function (the one without `'`)
* Occurrence of `nameValuePair` variable, it's function and content is confusing
* Improved example suggested by this change is much easier to understand and used
