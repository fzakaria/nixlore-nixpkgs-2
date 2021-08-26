From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting `services.plex.package` has no effect on the version run
Date: Thu, 26 Aug 2021 20:52:54 +0000
Message-ID: <135724.c906734804@nixpkgs.nixlore.dev>
In-Reply-To: <135724@nixpkgs.nixlore.dev>
References: <135724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135724#issuecomment-906734804
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you checked `--version` or something similar? The version in the store-path corresponds to the derivation's name. You only modified the source though. By setting `name = "plex-${version}"` the store-path should be correct as well.
