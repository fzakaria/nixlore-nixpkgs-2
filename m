From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] git: patch in completion scripts references to environment utilities
Date: Thu, 04 May 2023 20:23:13 +0000
Message-ID: <224474.c1535364058@nixpkgs.nixlore.dev>
In-Reply-To: <224474@nixpkgs.nixlore.dev>
References: <224474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224474#issuecomment-1535364058
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well a more general argument against prefixing `PATH` is that it would infect all subprocesses launched by Git, such as your editor for commit messages. A common annoyance for me is when various Nix wrappers insert a non-interactive `bash` into my `PATH` and break interactive shells launched from within other programs.
