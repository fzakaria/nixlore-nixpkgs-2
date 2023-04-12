From: "dantefromhell" <dantefromhell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-fhs: GitHub login is broken
Date: Wed, 12 Apr 2023 22:30:37 +0000
Message-ID: <207855.c1506049153@nixpkgs.nixlore.dev>
In-Reply-To: <207855@nixpkgs.nixlore.dev>
References: <207855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207855#issuecomment-1506049153
X-GitHub-Login: dantefromhell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I seem to have the exact same problem..

I can confirm that my particular problem still exists with version 1.77.1 installed via the `unstable` channel.

[EDIT]
I also found this issue to reproducably impact vscode functionalities:
- The Integrated Terminal, executing any command yields aboves error message
- The `direnv` vscode extension (https://marketplace.visualstudio.com/items?itemName=mkhl.direnv) is failing with a `stack smashing` error on startup
