From: "marius851000" <marius851000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] funkin: init at 0.4.1
Date: Sun, 11 Aug 2024 11:54:20 +0000
Message-ID: <163583.c2282733330@nixpkgs.nixlore.dev>
In-Reply-To: <163583@nixpkgs.nixlore.dev>
References: <163583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163583#issuecomment-2282733330
X-GitHub-Login: marius851000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Getting it into NixPkgs will allow maintenance by the Nix community (with all the Hydra CI the usual check that goes when someone update a dependancy), and having a flake on the Funkin repo would allow to run any revision with flake in a command like ``nix run github:FunkinCrew/Funkin/<rev>`` (it will run the flake at this revision. And given the flake reference the repo, it’ll compile and run funkin of that revision).

Ultimatly, they are not exclusive, and doing one could be usefull for the second (like limiting the amount of haxe package that need to be defined in Funkin, or increasing the cross-compilationity of Funkin and haxe package in general)
