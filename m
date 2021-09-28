From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/doc: clean up defaults and examples
Date: Tue, 28 Sep 2021 10:23:28 +0000
Message-ID: <136909.c929058335@nixpkgs.nixlore.dev>
In-Reply-To: <136909@nixpkgs.nixlore.dev>
References: <136909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136909#issuecomment-929058335
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you make `lib.literalExample` a deprecated alias instead? That way we don't break out-of-tree modules, giving them time to support both stable and unstable NixOS and allowing them to migrate.

Sure, that's what I had in mind.
 
> You could also add something like `lib.docbookDescription` with the same implementation as `literalExample` and a todo for a later pr to implement.

Sounds good.
