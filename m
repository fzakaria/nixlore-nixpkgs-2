From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweethome3d: fix impurity
Date: Thu, 05 May 2022 07:05:43 +0000
Message-ID: <171480.r962929294@nixpkgs.nixlore.dev>
In-Reply-To: <171480@nixpkgs.nixlore.dev>
References: <171480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171480#pullrequestreview-962929294
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Extracting store references automatically is nice.

Yeah, sounds like a new `fixupHook` would be useful for java packages (does not have to be a part of this PR). `find/grep` would probably turn into something  more robust (like considering `config.nix.storeDir`, or running external tool similar to `nix`'s `scanForReferences()`)

Reviewed-by: trofi <trofi@users.noreply.github.com>
