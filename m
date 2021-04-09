From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srb2: init at 2.2.8
Date: Fri, 09 Apr 2021 00:38:02 +0000
Message-ID: <105087.c816322715@nixpkgs.nixlore.dev>
In-Reply-To: <105087@nixpkgs.nixlore.dev>
References: <105087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105087#issuecomment-816322715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So I would remove the check for the cwd and remove every but 1 definition for the nix store?

where the srb2.pk3 file is located.

> I am just not sure how to most elegantly patch this? with a normal patch file i don't know where the location in the nix store will be?

Take a look how it is done in this package with substituteAll and @mpv@ https://github.com/NixOS/nixpkgs/blob/7248f89da2dab8bca3a9f4f11d0407d0c8e25e89/pkgs/applications/audio/curseradio/default.nix#L21
