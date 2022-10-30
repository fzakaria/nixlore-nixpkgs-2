From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mmseqs2: init at 14-7e284
Date: Sun, 30 Oct 2022 22:34:41 +0000
Message-ID: <198609.c1296366615@nixpkgs.nixlore.dev>
In-Reply-To: <198609@nixpkgs.nixlore.dev>
References: <198609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198609#issuecomment-1296366615
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried this and there's an extra file installed for completions (`util/bash-completion.sh`) which should be handled in a better way (search for `installShellCompletion` for examples). You could delete / recreate it properly in postInstall.
