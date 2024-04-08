From: "naggie" <naggie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rbdoom-3-bfg: Crash on startup with GOG version
Date: Mon, 08 Apr 2024 17:12:50 +0000
Message-ID: <236005.c2043266184@nixpkgs.nixlore.dev>
In-Reply-To: <236005@nixpkgs.nixlore.dev>
References: <236005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236005#issuecomment-2043266184
X-GitHub-Login: naggie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> renderprogs2

I don't have this folder in my directory obtained from steam. Is it present in GoG?


> How would one add another directory that contains base in the command line or settings file? I would have assumed /usr/share/doom3bfg should have been added by default?


I think it uses the current working directory in addition to the exe location, so you could with a wrapper script.
