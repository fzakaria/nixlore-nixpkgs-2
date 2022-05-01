From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] persistent-evdev: init at unstable-2022-01-14
Date: Sun, 01 May 2022 15:19:06 +0000
Message-ID: <163226.r958601673@nixpkgs.nixlore.dev>
In-Reply-To: <163226@nixpkgs.nixlore.dev>
References: <163226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163226#pullrequestreview-958601673
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

have a look at eg https://github.com/NixOS/nixpkgs/blob/master/pkgs/data/fonts/open-fonts/default.nix for fetchurl usage. that does pretty much the same thing you want to do: download a file and move its contents to a specific location. you won't need the `recursiveHash` since you're dealing with a single file though.
