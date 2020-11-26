From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] php80: init at 8.0.0
Date: Thu, 26 Nov 2020 12:26:57 +0000
Message-ID: <104159.c734269864@nixpkgs.nixlore.dev>
In-Reply-To: <104159@nixpkgs.nixlore.dev>
References: <104159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104159#issuecomment-734269864
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no glue how to remove json only in php80 attribute see_no_evil . Can you help me here?

That's easy!
```nix
{ name = "json"; enable = lib.versionOlder php.version "8.0"; }
```
