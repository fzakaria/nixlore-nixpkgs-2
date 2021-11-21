From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox: fix crash, enable debug symbols and clean up
Date: Sun, 21 Nov 2021 19:02:23 +0000
Message-ID: <146784.c974874349@nixpkgs.nixlore.dev>
In-Reply-To: <146784@nixpkgs.nixlore.dev>
References: <146784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146784#issuecomment-974874349
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm afraid this PR broke `nixosTests.firefox`, blocking the `nixos-unstable` channel.  So far I only blindly tried it on the commits directly before and after merging.
