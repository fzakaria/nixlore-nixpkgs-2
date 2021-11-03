From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchFromGit{Hub,Lab}: add meta.changelog
Date: Wed, 03 Nov 2021 14:24:37 +0000
Message-ID: <144141.c959232643@nixpkgs.nixlore.dev>
In-Reply-To: <144141@nixpkgs.nixlore.dev>
References: <144141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144141#issuecomment-959232643
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's ok for the fetcher to add this to its meta, but packages should provide their own changelog, because often enough, the github releases page is not the best changelog. For instance nix should have https://nixos.org/manual/nix/stable/release-notes/release-notes.html (which is an empty "header" page that should be fixed but that's beside the point)
