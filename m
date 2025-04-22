From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] overleaf: init at 4.2 & nixos/overleaf: init
Date: Tue, 22 Apr 2025 00:32:04 +0000
Message-ID: <216889.c2819771841@nixpkgs.nixlore.dev>
In-Reply-To: <216889@nixpkgs.nixlore.dev>
References: <216889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216889#issuecomment-2819771841
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > any update on state of things? It's kinda boring to use docker just for overleaf..
> 
> a nixos noob here :( but would you be willing to explain how you were able to set up the overleaf docker @bhankas ? thanks! there are many guides, but very less clarity for me. thanks for your efforts btw @camillemndn and @JulienMalka

You can checkout my solution to run overleaf with docker here: https://github.com/Yeshey/nixOS-Config/blob/main/modules/nixos/toHost/overleaf.nix, maybe it can help you
But I'm doing it in a way to work on aarch64, i havent tested in x86, also its pulling a fork i made to have full latex support instead of the upstream overleaf
