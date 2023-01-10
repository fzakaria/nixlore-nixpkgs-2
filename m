From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] nextcloudPackages: init and update various
Date: Tue, 10 Jan 2023 14:31:17 +0000
Message-ID: <210015.c1377367795@nixpkgs.nixlore.dev>
In-Reply-To: <210015@nixpkgs.nixlore.dev>
References: <210015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210015#issuecomment-1377367795
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just to confirm, you are referring to the fact that pkgs.nextcloud25Packages.apps.news went from `19.0.0` to `20.0.0`?

EDIT: I cannot find any mention of what their version numbers mean, and considering that you can safely upgrade from `19.0.0` to `20.0.0` on the same server, this did not seem "breaking" to me. it looks like `19.0.1` drops support for `php 7.3`, but so does `22.11`.
