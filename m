From: "alunduil" <alunduil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/trivial: Move pipe note into pipe documentation.
Date: Sat, 05 Dec 2020 16:16:58 +0000
Message-ID: <105984.c739316221@nixpkgs.nixlore.dev>
In-Reply-To: <105984@nixpkgs.nixlore.dev>
References: <105984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105984#issuecomment-739316221
X-GitHub-Login: alunduil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense.  I didn't know which way to take it since the note is useful in the manual as well (in fact, I'm wondering if most of these shouldn't be collapsed by default in the manual since they don't seem to be used for more than a reference when and if they're needed but I can handle that later).

I'll see about setting up a new pull request that fixes the documentation generation to ensure it's only pulling comments that are attached to a function.  Do you have any pointers on where to start looking into that?
