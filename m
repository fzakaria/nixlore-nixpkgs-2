From: "melias122" <melias122@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tvheadend: add tvheadend-latest alonside tvheadend
Date: Wed, 06 Jul 2022 10:37:51 +0000
Message-ID: <168620.c1176064751@nixpkgs.nixlore.dev>
In-Reply-To: <168620@nixpkgs.nixlore.dev>
References: <168620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168620#issuecomment-1176064751
X-GitHub-Login: melias122
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also why do we need this? If the last release version is a long time ago we should rather update the current version instead of introducing a new package.

Updating to latest master (aka v4.3) will break configs of most people using v4.2. Thats why I went with new package. If there is any other way to keep both versions or v4.3 only in unstable channel that would also work, but I am not expert on nix packages, so would need some help.
