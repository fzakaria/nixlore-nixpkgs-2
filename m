From: "jslight90" <jslight90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Revert "[23.05] gitlab: 16.1.4 -> 16.3.1"
Date: Thu, 07 Sep 2023 03:27:14 +0000
Message-ID: <253631.c1709422021@nixpkgs.nixlore.dev>
In-Reply-To: <253631@nixpkgs.nixlore.dev>
References: <253631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253631#issuecomment-1709422021
X-GitHub-Login: jslight90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This revert hasn't been pushed to the nixos-23.05 channel yet.  I just updated my database before rolling back the GitLab version and am now getting SQL errors because the schema is newer than the version.

Is there a way to temporarily override the NixOS module to use the new version in your other pull request, not just override the pkg?  ...or set nix-channel to use the master branch where Git is updated to a version supported by Gitaly?
