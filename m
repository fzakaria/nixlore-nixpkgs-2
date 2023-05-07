From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: fix missing gsettings-schemas dependency
Date: Sun, 07 May 2023 02:01:36 +0000
Message-ID: <230375.r1415835717@nixpkgs.nixlore.dev>
In-Reply-To: <230375@nixpkgs.nixlore.dev>
References: <230375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230375#pullrequestreview-1415835717
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/unityhub/default.nix#L25 looks like it's at least the second time XDG_DATA_DIRS in buildfhsenv has been noticed. That change was part of https://github.com/NixOS/nixpkgs/pull/204005 though XDG_DATA_DIRS is not directly referenced. I don't think that needs to be updated in this PR.

Reviewed-by: anund <anund@users.noreply.github.com>
