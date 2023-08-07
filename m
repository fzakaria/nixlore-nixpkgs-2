From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacs: update to 29.1
Date: Mon, 07 Aug 2023 01:07:36 +0000
Message-ID: <247357.c1667040413@nixpkgs.nixlore.dev>
In-Reply-To: <247357@nixpkgs.nixlore.dev>
References: <247357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247357#issuecomment-1667040413
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Please remove the redundant commits.
> 
> They contain useful documentation. Also, it deserves an issue.

Wouldn't that be better off as a source code comment in the top level packages declaration? Right there where the next person might be tempted to upgrade the default emacs version?

I agree that it's useful to keep the comment, but I don't usually go about perusing every historical commit touching a file to see if a change I'm planning on introducing might have been attempted and reverted. If the information is important enough to let other people know (which I agree it is), well... isn't that's what comments are for after all? :D
