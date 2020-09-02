From: "ahdyt" <ahdyt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make slstatus able to patch from diff
Date: Wed, 02 Sep 2020 10:12:39 +0000
Message-ID: <96675.c685555055@nixpkgs.nixlore.dev>
In-Reply-To: <96675@nixpkgs.nixlore.dev>
References: <96675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96675#issuecomment-685555055
X-GitHub-Login: ahdyt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for this Pull Request. However, I am not quite sure about its use.
> 
> What should switching the config file creation from `preBuild` to `postPatch` change? Both phases are _after_ the patch action. Afaik, `slstatus` does nothing in the `configurePhase`.
> 
> Could you please elaborate and perhaps give an example which worked after those changes? Thanks.

according to st, you can look here https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/st/default.nix, which is able to patch, then i guess it will work on slstatus, prebuild do skipping config phase while postpatch work. That's the example.
