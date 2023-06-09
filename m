From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP 8.0 removal
Date: Fri, 09 Jun 2023 14:55:48 +0000
Message-ID: <224505.c1584719670@nixpkgs.nixlore.dev>
In-Reply-To: <224505@nixpkgs.nixlore.dev>
References: <224505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224505#issuecomment-1584719670
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be better to just mark php80 as "broken" rather than the individual packages?

Ideally, we'd also only mark it broken when `lib.isInOldestRelease 2305` which would "automatically" happen before branch-off of 23.11.

I think I might shoot a PR to do this while reverting https://github.com/NixOS/nixpkgs/pull/232276 so that Grocy can still be used until branch-off. In the mean time, upstream will hopefully have released a PHP 8.1 compatible version (https://github.com/grocy/grocy/issues/2251).
