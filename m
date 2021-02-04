From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [A rather critical bugfix] fetchzip: fix `extraPostFetch` concatenation
Date: Thu, 04 Feb 2021 15:57:10 +0000
Message-ID: <111932.c773413571@nixpkgs.nixlore.dev>
In-Reply-To: <111932@nixpkgs.nixlore.dev>
References: <111932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111932#issuecomment-773413571
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do we need to do `chmod -R a-w "$out"` at all? I thought Nix handled that part.
