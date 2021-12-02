From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation.image: init
Date: Thu, 02 Dec 2021 23:07:29 +0000
Message-ID: <148186.c985073993@nixpkgs.nixlore.dev>
In-Reply-To: <148186@nixpkgs.nixlore.dev>
References: <148186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148186#issuecomment-985073993
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth That's all basically all I had in mind. This requires further testing and more thoughts/ideas from other people.
I am also not sure if this belongs in `virtualisation` anymore. The file naming also seems quite off because there is the "original" file `make-disk-image.nix` which does most of the magic. I am very lost now and can't even imagine how this module will even work with/without nixos-generators.
