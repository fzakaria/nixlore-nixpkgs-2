From: "rickhull" <rickhull@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: AdGuardHome settings should have a schema_version
Date: Mon, 06 Jun 2022 03:19:15 +0000
Message-ID: <173938.c1146992627@nixpkgs.nixlore.dev>
In-Reply-To: <173938@nixpkgs.nixlore.dev>
References: <173938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173938#issuecomment-1146992627
X-GitHub-Login: rickhull
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Alternatively, we could force the user to set the schema version by an assertion. That would break the least things and keep the nix-config compatible to future releases.

This has immediate appeal.  But this would break those who don't have it set yet have a working schema right now.  In this case, it would probably break less people to default to `schema_version = X`, perhaps with a big warning when the default is taken.  Just thinking out loud...
