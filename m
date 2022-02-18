From: "rhoriguchi" <rhoriguchi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotify-spicified: init
Date: Fri, 18 Feb 2022 17:14:17 +0000
Message-ID: <111946.r887542574@nixpkgs.nixlore.dev>
In-Reply-To: <111946@nixpkgs.nixlore.dev>
References: <111946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111946#pullrequestreview-887542574
X-GitHub-Login: rhoriguchi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion, it's easier to read, if you create a config file which you use with `spicetify-cli`. [Here](https://github.com/rhoriguchi/nixos-setup/blob/fb0422de0afb33bebcd1ae86156926d590579025/configuration/overlays/spotify-unwrapped.nix) is how I solved it, yours solves all themes which is better for the user. [Here](https://github.com/rhoriguchi/nixos-setup/commit/afd654ab54fd5b5089acc77c32d65694e6245429) is a commit where I first had `Dribbblish` but switched to `Glaze`, to give you an idea how you could do it in that case.
