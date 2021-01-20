From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impure nixos on other Linux distro
Date: Wed, 20 Jan 2021 20:00:44 +0000
Message-ID: <110105.c763897199@nixpkgs.nixlore.dev>
In-Reply-To: <110105@nixpkgs.nixlore.dev>
References: <110105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110105#issuecomment-763897199
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@holymonson You can use home-manager to manage `/etc`, see https://gist.github.com/danbst/eb55f9363c0b9151d65271ae6c20f39b

Otherwise maybe something like https://github.com/svanderburg/nix-processmgmt might fit your needs?
