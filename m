From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packagekit: update to flakes branch
Date: Tue, 28 Jul 2020 08:29:35 +0000
Message-ID: <94055.c664857732@nixpkgs.nixlore.dev>
In-Reply-To: <94055@nixpkgs.nixlore.dev>
References: <94055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94055#issuecomment-664857732
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried it in a VM.
```
pkcon get-packages
pkcon install celluloid
celluloid
```

I was able to start celluloid.

I noticed two things atm:

1.  packages under like gnome3. or pantheon. attributes don't show up in search results (so you can't install them)
2. removing packages seems broken?
Needs to be looked into deeper, but it seems to show a success to remove a package, but `nix-env -q` would show it still installed. 

Haven't tried gui's like gnome-software  yet, though, I'm betting they will be broken.

Will try to get good backtraces when I get to test it more and probably run into some crashes.
