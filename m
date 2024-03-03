From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: add ctags support for NixOS options
Date: Sun, 03 Mar 2024 22:05:27 +0000
Message-ID: <252091.r1913129400@nixpkgs.nixlore.dev>
In-Reply-To: <252091@nixpkgs.nixlore.dev>
References: <252091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252091#pullrequestreview-1913129400
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tried it out and it does what it says on the tin. 

It's definitely harder to use (in my opinion) by virtue of being wedded to nixpkgs as it is, and because it makes another tags file which needs to be configured to be used.

 `nix-doc tags .` is great because it's one command to run which makes tags for the entire `nixpkgs` repository. In order to use these tags, I have to run another command, and I have to know where the various attributes are exposed in `nixos/release.nix`.

Reviewed-by: philiptaron <philiptaron@users.noreply.github.com>
