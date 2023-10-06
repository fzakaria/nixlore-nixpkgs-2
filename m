From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing fails to delete old folders
Date: Fri, 06 Oct 2023 11:14:25 +0000
Message-ID: <259256.c1750437110@nixpkgs.nixlore.dev>
In-Reply-To: <259256@nixpkgs.nixlore.dev>
References: <259256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259256#issuecomment-1750437110
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see. I think that using such IDs for folders and devices is very uniqe usage... I tend towards suggesting to take the 1st commit of the PR, and `throw` a message when evaluating the script, in case the folders' IDs contain "/", _and_ `overrideFolders` is true. However, that would not solve your particular, usage. Perhaps we can talk with upstream about it? They are rather responsive from my experience.
