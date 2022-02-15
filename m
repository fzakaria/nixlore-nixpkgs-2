From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: 8.2.1719 -> 8.2.3455
Date: Tue, 15 Feb 2022 07:02:06 +0000
Message-ID: <159735.c1039924137@nixpkgs.nixlore.dev>
In-Reply-To: <159735@nixpkgs.nixlore.dev>
References: <159735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159735#issuecomment-1039924137
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's the sandbox that's different on macOS, `--pure` should behave identically on macOS and Linux. You might want to check your local env vars for anything terminal-related, though I'm not sure what affects MacVim's ability to interpret escape codes coming from external commands.
