From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxkbcommon: build with wayland support tools
Date: Thu, 22 Apr 2021 11:50:19 +0000
Message-ID: <117656.c824771724@nixpkgs.nixlore.dev>
In-Reply-To: <117656@nixpkgs.nixlore.dev>
References: <117656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117656#issuecomment-824771724
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg not sure if my comments came of wrong but I never intended to prevent this from being merged (but I realize now that I forgot to dismiss my earlier review, which was a blocker for me but is resolved now). My intention was simply to raise some concerns to see if they where considered so that we don't regret the decision later (and personally I don't see this change as really necessary but that doesn't mean that I'm against it - feel free to merge it). The very slightly increased closure size is no problem at all IMO but the addition of Wayland into the dependency chain could theoretically cause some issues (but if that would happen we could still look for other solutions than reverting the change).

Anyway, the tl;dr is to regard my position as neutral and that I have no issue if you or anyone else merges this PR. Sorry if that came of wrong.
