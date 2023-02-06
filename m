From: "urandom2" <urandom2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkNextcloudDerivation: expose generic as function
Date: Mon, 06 Feb 2023 10:07:29 +0000
Message-ID: <214840.c1418824824@nixpkgs.nixlore.dev>
In-Reply-To: <214840@nixpkgs.nixlore.dev>
References: <214840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214840#issuecomment-1418824824
X-GitHub-Login: urandom2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I concede that I implied we do this "boil the ocean" style, which was not intended as a hard ask. we should probably leave `nextcloud{23,24,25}` right where they are and just put `nextcloud.26` in the new place; my concern is I think it will be confusing for most users to see `pkgs.nextcloud` and it be neither a derivation nor the latest (or pinned stable) version of nextcloud.
