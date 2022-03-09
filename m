From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-music-kontrollers: init
Date: Wed, 09 Mar 2022 20:12:06 +0000
Message-ID: <106822.c1063322433@nixpkgs.nixlore.dev>
In-Reply-To: <106822@nixpkgs.nixlore.dev>
References: <106822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106822#issuecomment-1063322433
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `lv2ls` is not in nixpkgs.

Ah, sorry, it's part of lilv: ``nix-env -iA nixos.lilv``.

> Why does the test fail though?

You mean the output of lv2lint?
Presumably because the plugin is not 100% up to spec: https://github.com/OpenMusicKontrollers/lv2lint#usage

> And what is the url for? 

lv2's are audio plugins and the url is used as an identifier.


> I don't understand this package. Why would you use such a long command to test stuff?

You mean my ``flv2`` function?
That's just a convenient way to scan for plugins, choose one with fzf and run it.
I mostly use it in this exact situation: testing a new plugin.
For day to day usage, you'd use a regular host, like Ardour.
