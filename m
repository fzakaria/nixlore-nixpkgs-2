From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/gitea: keep calling the file itself evaluatable
Date: Sat, 04 Mar 2023 11:50:30 +0000
Message-ID: <219203.c1454712544@nixpkgs.nixlore.dev>
In-Reply-To: <219203@nixpkgs.nixlore.dev>
References: <219203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219203#issuecomment-1454712544
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all, when I start writing tests I don't care about the exact structure, so I'll just do `nix-build test.nix`, that's why I'm used to invoke tests like that (and I think that this is also more intuitive for newcomers, so both for usability and as a habit).
Second, having an argument that can't be autocalled (although it trivially could, because of lazy evaluation this won't even have a negative impact on the stuff defined in all-tests) isn't very nice.
