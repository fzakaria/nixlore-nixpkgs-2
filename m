From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.ModuleBuild: fix cross compilation
Date: Mon, 29 Nov 2021 15:42:06 +0000
Message-ID: <142349.c981756118@nixpkgs.nixlore.dev>
In-Reply-To: <142349@nixpkgs.nixlore.dev>
References: <142349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142349#issuecomment-981756118
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @zakame, thanks for your debugging! Just to be sure, do you see a way forward for fixing `ModuleBuild` or are you out of clues for now? Also I guess that given the number of rebuilds, this PR should target `staging` instead of `master`.

Hey, sorry I was busy elsewhere - yeah I'm currently out of clues especially as I'm testing this on both x66_64 and aarch64.  I'll review again and recreate for `staging` target 👍
