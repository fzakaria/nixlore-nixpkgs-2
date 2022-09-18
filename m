From: "colin-heffernan" <colin-heffernan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim opt packages are put in start directory
Date: Sun, 18 Sep 2022 02:04:14 +0000
Message-ID: <191614.c1250174138@nixpkgs.nixlore.dev>
In-Reply-To: <191614@nixpkgs.nixlore.dev>
References: <191614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191614#issuecomment-1250174138
X-GitHub-Login: colin-heffernan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going into `genPlugin`, opt is working fine. Coming out from `genPlugin`, and even out of `lib.mapAttrsToList`, the plugin is fine, and it says optional is true. Things go wrong somewhere after `res` inherits `plugins`.
