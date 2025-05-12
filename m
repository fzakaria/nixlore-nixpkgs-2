From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beetsPackages.filetote: init at 1.0.1
Date: Mon, 12 May 2025 13:03:10 +0000
Message-ID: <257943.c2872480814@nixpkgs.nixlore.dev>
In-Reply-To: <257943@nixpkgs.nixlore.dev>
References: <257943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257943#issuecomment-2872480814
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dansbandit I included this patch in the beets 2.2.0 -> 2.3.0 update happening at:

- https://github.com/NixOS/nixpkgs/pull/405156

Along with the fix where `beets` is being put in `nativeBuildInputs` (consistently with other plugins). It should also be a good idea to test it with beets 2.3.0 anyway.
