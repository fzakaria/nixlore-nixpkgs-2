From: "maj0e" <maj0e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging requests: acxi
Date: Mon, 16 Jan 2023 15:25:42 +0000
Message-ID: <210939.c1384211872@nixpkgs.nixlore.dev>
In-Reply-To: <210939@nixpkgs.nixlore.dev>
References: <210939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210939#issuecomment-1384211872
X-GitHub-Login: maj0e
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's where I got stuck with my previous attempt of creating the package. 
The paths have to be substituted with the corresponding location of the derivation in the nix store. So the patch probably needs to be created in the acxi.nix file, because only there I know what e.g. `pkgs.flac` evaluates to. But I have no idea how to do that...
