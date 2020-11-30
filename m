From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: use gold linker to speedup build
Date: Mon, 30 Nov 2020 08:02:31 +0000
Message-ID: <98331.c735622284@nixpkgs.nixlore.dev>
In-Reply-To: <98331@nixpkgs.nixlore.dev>
References: <98331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98331#issuecomment-735622284
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can try use lld as "isolated change of linker" and let look if something breaks. (but I need remember how to add lld to buildInputs first)
