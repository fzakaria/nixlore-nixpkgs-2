From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pylode: init at 2.8.6
Date: Fri, 21 Aug 2020 13:37:24 +0000
Message-ID: <95863.r472486226@nixpkgs.nixlore.dev>
In-Reply-To: <95863@nixpkgs.nixlore.dev>
References: <95863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95863#pullrequestreview-472486226
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It looks like this is supposed to be used as a standalone package. I recommend following the example of https://github.com/NixOS/nixpkgs/blob/master/pkgs/misc/autotiling/default.nix.

In ``all-packages.nix``, it's called as: ``autotiling = python3Packages.callPackage PATH_TO_NIX_FILE { };``

I'll review this more thoroughly once it more closely matches existing best practices.
