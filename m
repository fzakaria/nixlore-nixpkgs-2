From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-music: use system electron
Date: Sat, 14 Oct 2023 09:00:28 +0000
Message-ID: <260995.c1762746546@nixpkgs.nixlore.dev>
In-Reply-To: <260995@nixpkgs.nixlore.dev>
References: <260995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260995#issuecomment-1762746546
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The app opens and the debug tools of chrome are automatically opened
> 
> I looked a bit into this, and it looks like it is because we are running `electron` instead of the packaged binary. Setting an environment variable fixed it.
> 
> > The app randomly crashes at startup
> 
> Yeah.. vscode also randomly crashes for me. I don't have a solution.

Note that for VSCode, setting  `"window.titleBarStyle": "custom"` decreases significantly the crashes on my side.
