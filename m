From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustracer: fails on nixos-unstable
Date: Sun, 21 Jun 2020 20:00:00 +0000
Message-ID: <89481.c647174570@nixpkgs.nixlore.dev>
In-Reply-To: <89481@nixpkgs.nixlore.dev>
References: <89481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89481#issuecomment-647174570
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To make sure you don't get me wrong: you don't have to change your default channel, you can do something like this: `(import (builtins.fetchTarball https://github.com/NixOS/nixpkgs/archive/nixos-20.03-small.tar.gz) {}).rustracer` as temporary solution.
