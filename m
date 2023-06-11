From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: Use separate bin output for multiple packages
Date: Sun, 11 Jun 2023 11:02:00 +0000
Message-ID: <237028.r1473664649@nixpkgs.nixlore.dev>
In-Reply-To: <237028@nixpkgs.nixlore.dev>
References: <237028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237028#pullrequestreview-1473664649
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This seems reasonable, although we might also want to add an entry to the manual, just so people know they should use `lib.getBin`.  (I often don't remember to use this in my own Nix code...)

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
