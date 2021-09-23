From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: remove superfluous sha256:, convert hash = "sha256:..." to sha256 = "sha256:..."
Date: Thu, 23 Sep 2021 16:46:15 +0000
Message-ID: <139171.c925983045@nixpkgs.nixlore.dev>
In-Reply-To: <139171@nixpkgs.nixlore.dev>
References: <139171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139171#issuecomment-925983045
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also sceptic of the benefits. Treewide commits like this make backporting changes harder, especially when they happen in the `sha256` place of packages.
