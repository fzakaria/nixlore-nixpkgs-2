From: "jpds" <jpds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] caddy: Allow adding external plugins
Date: Thu, 12 Oct 2023 22:14:50 +0000
Message-ID: <259275.c1760446463@nixpkgs.nixlore.dev>
In-Reply-To: <259275@nixpkgs.nixlore.dev>
References: <259275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259275#issuecomment-1760446463
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ultimately, a hash needs to be presented to the user somewhere.

For those who just use Caddy, life continues as normal; those of us who require plugins will of course have to deal with the dance to getting the new hash everytime - but that's an OK trade-off as it's all managed by nix in the end (which is significantly better than the alternative of random binaries made by `xcaddy`).
