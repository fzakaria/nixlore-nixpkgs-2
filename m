From: "divanorama" <divanorama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remarkable-linux-client: init at unstable-2017-10-27
Date: Sun, 27 Dec 2020 17:07:41 +0000
Message-ID: <107450.c751492154@nixpkgs.nixlore.dev>
In-Reply-To: <107450@nixpkgs.nixlore.dev>
References: <107450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107450#issuecomment-751492154
X-GitHub-Login: divanorama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tried on Gentoo amd64 with sandbox=true
- build succeeds :heavy_check_mark: 
- app connects to reMarkable cloud and sees my pdf files :heavy_check_mark: 

Great to see this app in nixpkgs! One small quirk is that I had to use nixGL on Gentoo, app seems to need openGL to start.

Note: I've also recently added cli client rmapi to my nur repo https://github.com/divanorama/nur-packages/blob/master/pkgs/rmapi/default.nix maybe can be moved to nixpkgs too
