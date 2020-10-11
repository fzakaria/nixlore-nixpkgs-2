From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: "Something has gone wrong." (cannot login)
Date: Sun, 11 Oct 2020 21:01:55 +0000
Message-ID: <100030.c706767674@nixpkgs.nixlore.dev>
In-Reply-To: <100030@nixpkgs.nixlore.dev>
References: <100030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100030#issuecomment-706767674
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The command has to be

`nixos-rebuild -I nixpkgs=https://github.com/worldofpeace/nixpkgs/archive/pantheon-stuff-20.09.tar.gz boot`
