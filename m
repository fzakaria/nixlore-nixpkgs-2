From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: drop -l$NIX_BUILD_CORES
Date: Wed, 16 Nov 2022 22:34:16 +0000
Message-ID: <192447.c1317764117@nixpkgs.nixlore.dev>
In-Reply-To: <192447@nixpkgs.nixlore.dev>
References: <192447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192447#issuecomment-1317764117
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Much of what I do with NixOS involves frequently performing fairly massive rebuilds on my workstation, and this change has made that *substantially* more unpleasant. I don't know what the solution is but I wanted to chime in to say that this is a significant problem for my personal workflow.
