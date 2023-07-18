From: "nifoc" <nifoc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: make mix interpreter path absolute
Date: Tue, 18 Jul 2023 11:20:29 +0000
Message-ID: <244147.c1640031125@nixpkgs.nixlore.dev>
In-Reply-To: <244147@nixpkgs.nixlore.dev>
References: <244147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244147#issuecomment-1640031125
X-GitHub-Login: nifoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We can't get rid of the `${coreutils}/bin/env` part, because without it all scripts are interpreted as shell scripts.

According to this (very old) PR this seems to be a quirk of macOS: #9671

The change from the above PR was adjusted to what we currently have here: https://github.com/NixOS/nixpkgs/pull/10122#issuecomment-144026474

Is there a limit on the "length" of a shebang? Doesn't seem to be an issue anymore. I double checked this on macOS and Linux.
