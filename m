From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/cryptpad: init, cryptpad: init at 2024.6.0
Date: Tue, 19 Dec 2023 16:45:11 +0000
Message-ID: <251687.c1863119843@nixpkgs.nixlore.dev>
In-Reply-To: <251687@nixpkgs.nixlore.dev>
References: <251687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251687#issuecomment-1863119843
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But that's ok, I'm trying to create a flake for this that I can then import in my infrastructure and test it that way. Taking inspiration from https://github.com/reckenrode/nix-foundryvtt

I've made a flake (https://github.com/michaelshmitty/cryptpad-flake) that I can easily iterate on and test in my infrastructure. The goal is to backport the code there as suggestions onto the PR here. I got it all up and running on my end but I had to fix some quirks like making sure the default generated config has all the paths in it as well.
