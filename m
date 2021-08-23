From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: split dev output
Date: Mon, 23 Aug 2021 08:34:33 +0000
Message-ID: <135340.c903558135@nixpkgs.nixlore.dev>
In-Reply-To: <135340@nixpkgs.nixlore.dev>
References: <135340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135340#issuecomment-903558135
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Having a separate `man` output allows you also to iterate over every package in nixpkgs that has this output and install them, without having to install the software itself.

This allows you to search all man pages for a cli flag for example and view what software documents this. Similar to how some distributions provide an online man page viewer, but locally. Same thing for `.info` files.

In case you often miss man pages, you can customize `environment.extraOutputsToInstall`:

https://search.nixos.org/options?channel=unstable&show=environment.extraOutputsToInstall&from=0&size=50&sort=relevance&query=extra+outputs

I asked about this exact topic a while back in discourse https://discourse.nixos.org/t/would-output-splitting-prs-be-welcome/11249
