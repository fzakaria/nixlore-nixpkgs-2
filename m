From: "nova-nowiz" <nova-nowiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some applications from kde or gnome don't work when installed
Date: Thu, 03 Dec 2020 16:59:13 +0000
Message-ID: <105052.c738138747@nixpkgs.nixlore.dev>
In-Reply-To: <105052@nixpkgs.nixlore.dev>
References: <105052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105052#issuecomment-738138747
X-GitHub-Login: nova-nowiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I guess on other distros, the fact that installing apps is only done by the root user makes installing apps like Evolution, Korganizer, and the Kontact suite a breeze but on NixOS these sorts of installs are not as easy.
That makes sense and it's a pretty interresting limitation of nix :thinking:.
I'll wait for the kde team on this subject to know if they face the same limitations.

One way of avoiding this limitation is to provide a NixOS config option.
Having a `program.evolution.enable` option in `configuration.nix` would be the best solution in my opinion.
The same goes for kdeApplications, they could have `programs.*.enable` options.
What are your thoughts on this possible solution?
