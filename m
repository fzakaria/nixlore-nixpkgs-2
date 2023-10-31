From: "hmajid2301" <hmajid2301@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.t-smart-tmux-session-manager: init at 2.8.0
Date: Tue, 31 Oct 2023 11:33:56 +0000
Message-ID: <252214.c1787038180@nixpkgs.nixlore.dev>
In-Reply-To: <252214@nixpkgs.nixlore.dev>
References: <252214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252214#issuecomment-1787038180
X-GitHub-Login: hmajid2301
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you use the t command when not in tmux?

Yes, outside of tmux it creates a new session (or loads one if it exists)

> unless maybe the plugin doesn't use zoxide if it's not in PATH.

I think it needs zoxide and fzf as deps, actually. Will update as 
suggested above :thinking:!
