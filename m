From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] solaar: 1.1.3 -> 1.1.4 and clean up
Date: Tue, 05 Jul 2022 07:24:23 +0000
Message-ID: <180191.r1028165333@nixpkgs.nixlore.dev>
In-Reply-To: <180191@nixpkgs.nixlore.dev>
References: <180191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180191#pullrequestreview-1028165333
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 180191` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- solaar

Don't have any devices to test with, but the app seems to work as expected otherwise. If I understand correctly, the migration should be transparent for people referencing `logitech-udev-rules` too.

The rules seem to be installed in `${solaar}/share/solaar/udev-rules.d/` as well. Do you want to deduplicate/remove them, or just leave it be?

Reviewed-by: viraptor <viraptor@users.noreply.github.com>
