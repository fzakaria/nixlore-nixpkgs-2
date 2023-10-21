From: "oscen0" <oscen0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rbdoom-3-bfg: Crash on startup with GOG version
Date: Sat, 21 Oct 2023 04:58:47 +0000
Message-ID: <236005.c1773669665@nixpkgs.nixlore.dev>
In-Reply-To: <236005@nixpkgs.nixlore.dev>
References: <236005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236005#issuecomment-1773669665
X-GitHub-Login: oscen0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had to symlink /usr/share/doom3bfg/base/renderprogs2 into ~/.local/share/doom3bfg/base/renderprogs2 to make it work. I think it used to just have /usr/share/doom3bcfg in the search path, but it no longer adds that.

How would one add another directory that contains base in the command line or settings file? I would have assumed /usr/share/doom3bfg should have been added by default?
