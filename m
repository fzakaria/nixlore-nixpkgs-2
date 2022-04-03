From: "kstrafe" <kstrafe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openconnect-sso: Init at 4430cb09ae
Date: Sun, 03 Apr 2022 06:07:16 +0000
Message-ID: <166831.c1086784029@nixpkgs.nixlore.dev>
In-Reply-To: <166831@nixpkgs.nixlore.dev>
References: <166831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166831#issuecomment-1086784029
X-GitHub-Login: kstrafe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like you are attempting to import some out of tree derivation(s), but ofborg is not liking that:
> 
> > access to URI 'https://github.com/vlaci/openconnect-sso' is forbidden in restricted mode
> 
> I am a bit new to NixOS contributing, but I think you are not supposed to use any outside software other than that specified by the fetch functions.

I don't understand why, as `openconnect` uses `fetchFromGitLab`. It's just that we have no `sha256` (and builtins.fetchGit doesn't appear to support it).
