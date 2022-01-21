From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/options: Add mkPackageOption
Date: Fri, 21 Jan 2022 18:24:28 +0000
Message-ID: <155669.c1018755068@nixpkgs.nixlore.dev>
In-Reply-To: <155669@nixpkgs.nixlore.dev>
References: <155669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155669#issuecomment-1018755068
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, it seems to me that the docs for the nixpkgs library itself in ^/doc/functions/… are auto-generated (at least the part containing the `lib.options` functions), and I’ve tried to rebuild them by doing `nix-shell` and then `make all`, but the built docs (which include `mkEnableOption`) never change. Do I need to format my comment specially? (I’m pretty sure the comment is the source of the text, no-where else is it to be found)
