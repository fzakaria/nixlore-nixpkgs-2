From: "herberteuler" <herberteuler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica: repeatedly having to add `Mathematica_13.1.0_BNDL_LINUX.sh` to nix store is annoying
Date: Mon, 26 Sep 2022 01:41:44 +0000
Message-ID: <192886.c1257364618@nixpkgs.nixlore.dev>
In-Reply-To: <192886@nixpkgs.nixlore.dev>
References: <192886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192886#issuecomment-1257364618
X-GitHub-Login: herberteuler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, my guess is garbage collection too. Installing Mathematica takes a long time, and I have done many re-installations without adding the script while debugging derivations for new versions.

Another way to avoid constantly adding the script is to use `nix-env -i` to install Mathematica. This "pins" Mathematica to a specific revision, but I think this is acceptable given that Mathematica itself only receives a new release every year or so.
