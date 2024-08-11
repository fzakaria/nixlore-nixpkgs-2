From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] funkin: init at 0.4.1
Date: Sun, 11 Aug 2024 21:08:16 +0000
Message-ID: <163583.c2282890207@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583#issuecomment-2282890207
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I got it to compile and run, but it’ll need some bit of cleaning now (and that’s a lot of override too). I took a look, and sadly, builtins.fetchGit, which allow to fetch Git revision without hash, is not allowed in NixPkgs for some reason, thought I think I should make a quick and dirty tools that fetch the hash.

So, @ninjamuffin99 , regarding change that would be usefull, it is to not write data in the program directory. It’s something pretty much every FNF fork I’ve compiled for Nix did, and that I had to patch every time to instead store things in the user directory, for the simple reason that the Nix store is read only.
Also I haven’t had time to test the new week-end (seems interesting). Does it use hxcodec? I got it to work in the past for Psych-Engine and the wonderfull Dusk Till Dawn, but I would like to test it on this engine. If not, which mod can I use to test it?
