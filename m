From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lib.literalOption` or better option marker rendering
Date: Sat, 10 Feb 2024 02:27:03 +0000
Message-ID: <257302.c1936819325@nixpkgs.nixlore.dev>
In-Reply-To: <257302@nixpkgs.nixlore.dev>
References: <257302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257302#issuecomment-1936819325
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should probably be `literalOption options.services.postgresql.enable`, because this allows it to work for submodules too.
