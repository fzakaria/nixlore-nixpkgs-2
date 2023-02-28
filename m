From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maubot: init at 0.4.1
Date: Tue, 28 Feb 2023 17:10:54 +0000
Message-ID: <154261.c1448550205@nixpkgs.nixlore.dev>
In-Reply-To: <154261@nixpkgs.nixlore.dev>
References: <154261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154261#issuecomment-1448550205
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this is ready again.

There is `passthru.optional-dependencies`, but I think it's inconvenient for the end users, it's better suited for libraries where the maintainers of dependent packages know how to use it. For binaries, builder parameter seems like the better option.
