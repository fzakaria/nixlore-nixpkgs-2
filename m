From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Modules opening firewall ports by default
Date: Thu, 09 Dec 2021 18:23:57 +0000
Message-ID: <149889.c990108908@nixpkgs.nixlore.dev>
In-Reply-To: <149889@nixpkgs.nixlore.dev>
References: <149889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149889#issuecomment-990108908
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the evaluation warning makes the most sense, but it should mention some kind of deprecation window, so it can be removed in a year or so. Would be happy to review such a PR for `services/networking/unifi.nix`, but I'm afraid I have no time currently to implement it myself.
