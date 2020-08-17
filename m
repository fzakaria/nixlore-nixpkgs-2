From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binwalk-full: enable visual entropy graphing (needs matplotlib)
Date: Mon, 17 Aug 2020 20:18:48 +0000
Message-ID: <95580.c675092260@nixpkgs.nixlore.dev>
In-Reply-To: <95580@nixpkgs.nixlore.dev>
References: <95580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95580#issuecomment-675092260
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh `binwalk` and `binwalk-full` currently are not exposed via `all-packages.nix`, and only live in the python package set. I think it's fine for now to just add it to `propagatedBuildInputs`.
