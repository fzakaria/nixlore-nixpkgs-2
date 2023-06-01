From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/signald: automatically migrate db
Date: Thu, 01 Jun 2023 18:43:38 +0000
Message-ID: <202923.c1572596418@nixpkgs.nixlore.dev>
In-Reply-To: <202923@nixpkgs.nixlore.dev>
References: <202923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202923#issuecomment-1572596418
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this safe to use?

Yes.

> Why doesn't signald does this by itself?

No idea. It should be quite easy to run migrations in code but for a reason I don’t understand, some applications don’t do this.
