From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some applications from kde or gnome don't work when installed
Date: Sat, 28 Nov 2020 14:24:11 +0000
Message-ID: <105052.c735237121@nixpkgs.nixlore.dev>
In-Reply-To: <105052@nixpkgs.nixlore.dev>
References: <105052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105052#issuecomment-735237121
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How did you install these programs? With nix-env, home-manager, configuration.nix ?

Can you retry lauching evolution with `services.gnome3.evolution-data-server.enable` option set to true?
