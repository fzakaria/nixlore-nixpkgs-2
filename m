From: "mikedlr" <mikedlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: have per-user groups instead of common 'users' group
Date: Mon, 13 Oct 2025 18:03:01 +0000
Message-ID: <198296.c3398543892@nixpkgs.nixlore.dev>
In-Reply-To: <198296@nixpkgs.nixlore.dev>
References: <198296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198296#issuecomment-3398543892
X-GitHub-Login: mikedlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This remains a valid request and doesn't seem to have been implemented, though I think it's a feature request rather than a bug. The feature name is "user private groups" on most distributions. The feature as on debian here:

https://wiki.debian.org/UserPrivateGroups

The benefit summary is that it allows groups of users who are all in a common group to have a setgrp directory where any files they create will be available to all the other members of the group. That can be very useful for collaboration. 

in order for this to work properly both user management with `useradd` and declarative user management in configuration.nix should be update.
