From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: use fetchFromGitHub, fix shellcheck hints
Date: Fri, 22 Dec 2023 02:06:58 +0000
Message-ID: <238836.c1867141141@nixpkgs.nixlore.dev>
In-Reply-To: <238836@nixpkgs.nixlore.dev>
References: <238836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238836#issuecomment-1867141141
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, but using fetchgit is slower and more prune to reproducible issues. Using GitHubs zip download does not have those problems.

You can always work with normal overlays which offer you way more freedom to adjust Mastodon however you like. I am doing that myself, too, and adding a custom skin on top for which I added runHook to all phases to make that simpler. See https://github.com/SuperSandro2000/nixos-modules/blob/master/modules/mastodon.nix#L21

Mastodon shouldn't really be more special than other packages that are often customized.
