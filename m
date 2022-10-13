From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: disable obsolete features at compile-time
Date: Thu, 13 Oct 2022 20:16:36 +0000
Message-ID: <192877.r1141445637@nixpkgs.nixlore.dev>
In-Reply-To: <192877@nixpkgs.nixlore.dev>
References: <192877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192877#pullrequestreview-1141445637
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Unfortunately, by my testing this would break build of `python3Packages.freezegun` and consequently many other packages.  That would need to get addressed before merging.
