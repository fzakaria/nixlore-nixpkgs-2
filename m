From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] mastodon: 3.3.0 -> 3.4.0
Date: Mon, 17 May 2021 23:30:20 +0000
Message-ID: <122287.c842710191@nixpkgs.nixlore.dev>
In-Reply-To: <122287@nixpkgs.nixlore.dev>
References: <122287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122287#issuecomment-842710191
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should work out now. I updated the description with a short Upgrade Guide.

Currently I don't really see a solution for automatically running `tootctl cache clear` after an upgrade. @Izorkin's solution would run it everytime `mastodon-init-db.service` is started, which is far too often imo.

Release notes are not necessary here, as the Mastodon module isn't available in the stable release.
