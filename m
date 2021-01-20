From: "afix-space" <afix-space@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add cgit sub-service
Date: Wed, 20 Jan 2021 13:26:33 +0000
Message-ID: <109915.c763604562@nixpkgs.nixlore.dev>
In-Reply-To: <109915@nixpkgs.nixlore.dev>
References: <109915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109915#issuecomment-763604562
X-GitHub-Login: afix-space
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that some settings could be multiple (section, repo.url, repo.path, repo.desc, repo.owner...).
This could have been solved by coercedTo like ini in pkgs/pkgs-lib/formats.nix, but they also have to be in a specific order.
Suddenly I need to take a nix pill or a hmenke gist before. :-)
