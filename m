From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkCoqDerivation: do not set DESTDIR
Date: Sun, 19 Jun 2022 13:59:48 +0000
Message-ID: <178131.c1159734141@nixpkgs.nixlore.dev>
In-Reply-To: <178131@nixpkgs.nixlore.dev>
References: <178131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178131#issuecomment-1159734141
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>There is no reason to mess with DESTDIR…

I'm pretty sure that there was a reason. And IIUC this was the conclusion of @CohenCyril's interactions with @gares on the proper way to set up where to install Coq libraries.

This is a question that has been going on for years in nixpkgs with PRs going back and forth, from COQLIB to COQMF_COQLIB to DESTDIR, and back, and I still have no idea what is the proper Coq support for the type of installation method that Nix requires. But clearly, there is a lack of documentation and insufficient communication between all the actors involved.
