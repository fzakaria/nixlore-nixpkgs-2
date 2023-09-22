From: "crowod" <crowod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode crash when open new window
Date: Fri, 22 Sep 2023 04:48:33 +0000
Message-ID: <256327.c1730796621@nixpkgs.nixlore.dev>
In-Reply-To: <256327@nixpkgs.nixlore.dev>
References: <256327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/256327#issuecomment-1730796621
X-GitHub-Login: crowod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @crowod, if a workaround would help: can you try with X11, or try with vscode 1.78.2 or below?
> 
> I've found that 1.80 has at least a couple of problems on wayland, (vscodium too).

Yes, I had to forcefully run vscode in xwayland and it is working normally now. I found that https://github.com/microsoft/vscode/issues/193216 is relevant.
