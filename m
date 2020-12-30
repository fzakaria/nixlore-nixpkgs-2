From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lib.generators.toINI cannot generate files without "sections"
Date: Wed, 30 Dec 2020 17:59:29 +0000
Message-ID: <107491.c752707337@nixpkgs.nixlore.dev>
In-Reply-To: <107491@nixpkgs.nixlore.dev>
References: <107491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107491#issuecomment-752707337
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think adding a layer of indirection is a bad idea here. It makes things less than obvious and will likely cause problems in the scenario you highlighted when users try to access values from `settings`.
