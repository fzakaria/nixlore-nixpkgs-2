From: "JonnieCache" <JonnieCache@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-fhs: GitHub login is broken
Date: Fri, 26 Jul 2024 15:16:45 +0000
Message-ID: <207855.c2252980516@nixpkgs.nixlore.dev>
In-Reply-To: <207855@nixpkgs.nixlore.dev>
References: <207855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207855#issuecomment-2252980516
X-GitHub-Login: JonnieCache
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI you can click cancel in the "signing in..." popup in vscode, and it says something like `"would you like to try a different login method? (local server)"`

This alternative path doesn't rely on custom url scheme handlers etc, and worked for me immediately on vscode.fhs with plasma6 on nixos 24.05
