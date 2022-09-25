From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] akkoma: init at 3.5.0
Date: Sun, 25 Sep 2022 10:47:02 +0000
Message-ID: <192285.c1257166885@nixpkgs.nixlore.dev>
In-Reply-To: <192285@nixpkgs.nixlore.dev>
References: <192285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192285#issuecomment-1257166885
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> lgtm
> 
> Personally my setup generates static_dir in a derivation, although this is probably better suited towards a local nixos module
> 
> Also this doesn’t contain admin_fe which might make moderation harder on multi-user instances

I reworked the frontend integration somewhat so that it should both be easy to have a setup that simply works out of the box or extensive modifications with a custom derivation.

With respect to `admin_fe` I was confused by the out‐of‐date information in the Git repository. I’ll try to package it and add it in the module as default admin frontend.
