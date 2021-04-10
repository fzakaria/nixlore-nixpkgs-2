From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beam-packages: init elixir_ls 0.7.0
Date: Sat, 10 Apr 2021 14:10:33 +0000
Message-ID: <118950.c817142687@nixpkgs.nixlore.dev>
In-Reply-To: <118950@nixpkgs.nixlore.dev>
References: <118950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118950#issuecomment-817142687
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One weird thing is that nix-review doesn't detect a change in packages, and so builds nothing. This might have to do with beamPackages not being recognized as a "Package Set" (example).

That needs fixing rather sooner than later because ofborg does not detect eval errors in this case.

> Now, I am not a lawyer, but Nixpkgs is also licensed under MIT, with a copyright to edolstra and Nixpkgs/NixOS contributors, and it seems @hauleth has contributed to Nixpkgs, so the Nixpkgs license should be a superset of the one from @hauleth's repository? But I think it's still better to have his explicit permission.

> Since he might not be available, perhaps I can add a TODO comment about attribution and whenever he comes forward we can rectify that?

Adding him to the commit as an author is enough. His code is also licensed under MIT.
