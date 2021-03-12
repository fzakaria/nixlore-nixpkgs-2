From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: move overrides into new lines, drop not required
Date: Fri, 12 Mar 2021 01:16:11 +0000
Message-ID: <115500.c797164633@nixpkgs.nixlore.dev>
In-Reply-To: <115500@nixpkgs.nixlore.dev>
References: <115500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115500#issuecomment-797164633
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilds are because python38Packages.backports_ssl_match_hostname is no longer null. It is only required for Python < 3.7. Going to drop it in another PR.
