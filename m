From: "gfranxman" <gfranxman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 1password op commandline no longer works since desktop app integration was introduced
Date: Fri, 26 Jan 2024 15:51:08 +0000
Message-ID: <258139.c1912285198@nixpkgs.nixlore.dev>
In-Reply-To: <258139@nixpkgs.nixlore.dev>
References: <258139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258139#issuecomment-1912285198
X-GitHub-Login: gfranxman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, the same on osx with latest everything.

OS: Sonoma 14.2.1 (23C71)

1password app: 1Password for Mac 8.9.11 (80911019)
- Touch ID is on, required every 2 weeks
- updates are installed automatically from the production release channel
- connect with 1password cli is on
- use the ssh agent is off
 
op command line: 2.24.0
- installed with brew
- link from /opt/homebrew/bin/op -> /opt/homebrew/Caskroom/1password-cli/2.24.0/op
- link from /usr/local/bin/op -> /opt/homebrew/Caskroom/1password-cli/2.24.0/op


```
$ which op
/usr/local/bin/op

$ op signin
[ERROR] 2024/01/26 10:43:32 connecting to desktop app: 1Password CLI couldn't connect to the 1Password desktop app. To fix this, update the desktop app to the latest version. If you're still having trouble connecting, restart the app. If you're using version 8.10.12 or earlier of the app, the 1Password CLI binary must be located in /usr/local/bin/op.
```
