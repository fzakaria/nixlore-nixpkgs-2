From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] php.buildComposerProject: warn about outdated vendorHash
Date: Wed, 04 Oct 2023 12:12:01 +0000
Message-ID: <258985.r1657380496@nixpkgs.nixlore.dev>
In-Reply-To: <258985@nixpkgs.nixlore.dev>
References: <258985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258985#pullrequestreview-1657380496
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Nice one!

I don't mind removing the possibility to build a package without `composer.lock` file because this is definitely not reproducible, so getting rid of that make sense.

For the rest, nothing to add here, just a big thanks!

Reviewed-by: drupol <drupol@users.noreply.github.com>
