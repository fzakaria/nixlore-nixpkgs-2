From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassx{,2}: drop
Date: Fri, 17 Feb 2023 12:10:43 +0000
Message-ID: <216748.c1434553747@nixpkgs.nixlore.dev>
In-Reply-To: <216748@nixpkgs.nixlore.dev>
References: <216748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216748#issuecomment-1434553747
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you accidentally deleted `pkgs/applications/misc/keepassx/community.nix`, hence the eval error.

Also, it looks like like your change to the `aliases.nix` isn't sorted alphabetically.

See https://github.com/NixOS/nixpkgs/pull/174634/commits/9f29abc007892dc923e1c7893bb219bf7a870721 for a similar change.
