From: "fkautz" <fkautz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pidgin: now builds and runs on osx
Date: Wed, 01 Jul 2020 01:39:00 +0000
Message-ID: <91882.c652136250@nixpkgs.nixlore.dev>
In-Reply-To: <91882@nixpkgs.nixlore.dev>
References: <91882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91882#issuecomment-652136250
X-GitHub-Login: fkautz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I've ran `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"` and found a problem with a downstream purple-matrix library. libpurple is pidgin's library for building IM messages on. It's in pidgin-plugins. I have a fix for it that I intend to submit after this one since it's a different package.
