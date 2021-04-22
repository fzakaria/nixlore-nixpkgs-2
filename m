From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Thu, 22 Apr 2021 00:00:23 +0000
Message-ID: <116365.c824440338@nixpkgs.nixlore.dev>
In-Reply-To: <116365@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#issuecomment-824440338
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@omasanori Really sorry to cause more work for you, but it seems that I needed to revert `ax_prog_cxx_for_build.m4` too, since now there seems to be a problem with linker flags for C++ compilation (it doesn't fail when running `configure`, but that's probably just luck). https://github.com/collares/nixpkgs/commit/bb3b98e23604ab5cc404922c15f878f6be380898 replaces the last commit. Thanks :)
