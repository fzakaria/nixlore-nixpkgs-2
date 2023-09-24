From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Update vim plugins
Date: Sun, 24 Sep 2023 20:18:25 +0000
Message-ID: <257125.c1732660351@nixpkgs.nixlore.dev>
In-Reply-To: <257125@nixpkgs.nixlore.dev>
References: <257125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257125#issuecomment-1732660351
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do I just remove the plugin from vim-plugin-names and add it as an override?

Yes, make sure it is removed from `generated.nix` as well, which the update script should be able to do

> How would this work when these changes are made? `fetchFromGitHub` fetches the source from GitHub right? But that no longer exist, so won't that just move the 404 to the user installing the package?

The source code is cached, so as long as the user has access to cache.nixos.org, they won't get a 404
