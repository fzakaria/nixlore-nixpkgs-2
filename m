From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: remove systemd option incompatible with nodejs
Date: Mon, 27 Sep 2021 14:30:22 +0000
Message-ID: <139632.c927931147@nixpkgs.nixlore.dev>
In-Reply-To: <139632@nixpkgs.nixlore.dev>
References: <139632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139632#issuecomment-927931147
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The MemoryDenyWriteExecute systemd option is widely known to be incompatible with nodejs, and causes service crashes as reported in #119687.

Please include detail like this in your commit message as well as the PR body.  It makes it much easier to review history in the future, and will remain accessible forever in git history, whereas one day GitHub might be gone. :)
