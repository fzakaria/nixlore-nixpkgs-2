From: "GRBurst" <GRBurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `cygpath: command not found` when using `spaceship-prompt`
Date: Wed, 16 Jun 2021 08:29:23 +0000
Message-ID: <118146.c862163639@nixpkgs.nixlore.dev>
In-Reply-To: <118146@nixpkgs.nixlore.dev>
References: <118146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118146#issuecomment-862163639
X-GitHub-Login: GRBurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just some information I'd like to add, since I am facing the same issue.

The error seems to be populated by `command-not-found`? and disabling it `programs.command-not-found.enable = false` prevents it from being displayed.
