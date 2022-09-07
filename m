From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/xdg/xdg-open: init
Date: Wed, 07 Sep 2022 03:19:48 +0000
Message-ID: <187293.r1098471664@nixpkgs.nixlore.dev>
In-Reply-To: <187293@nixpkgs.nixlore.dev>
References: <187293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187293#pullrequestreview-1098471664
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think duplicating upstream code is a good idea.

We should rather patch the regular xdg-open to handle our FHSEnvs the same as other container runtimes (i.e. flatpak).  
We should probably even propose that upstream. Perhaps not in specific to NixOS but for all containerised apps.

Alternatively, we could also just pretend our FHSEnv'd apps are flatpaks.
