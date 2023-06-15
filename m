From: "sukhmel" <sukhmel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourceInputCompletionHook: init
Date: Thu, 15 Jun 2023 21:10:05 +0000
Message-ID: <104225.c1593728208@nixpkgs.nixlore.dev>
In-Reply-To: <104225@nixpkgs.nixlore.dev>
References: <104225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104225#issuecomment-1593728208
X-GitHub-Login: sukhmel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came upon this PR searching for some way to troubleshoot what's going on with completions in my shells, namely bash and zsh.

What I get right now is `XDG_BASE_DIRS` being correctly populated with `/share` contents, but bash refusing to load that completions at all. With zsh it seems like I'd need to also reload completions somehow, could you hint if it is possible already and what is the current state of affairs with this PR?
