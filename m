From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nix-gitignore: Optimise performance"
Date: Mon, 04 Jan 2021 13:20:34 +0000
Message-ID: <107715.c753970888@nixpkgs.nixlore.dev>
In-Reply-To: <107715@nixpkgs.nixlore.dev>
References: <107715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107715#issuecomment-753970888
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/106172#issuecomment-751379374 for an example of a behaviour change. It appears that negative patterns were not working correctly. 

Is breaking negative patterns fundamental to the performance improvement? If so maybe the new functions should be added under a new name? If not then a fix that preserves support for negative patterns is very welcome.
