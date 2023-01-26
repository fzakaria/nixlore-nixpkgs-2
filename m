From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild overrides configuration.nix with weird XML 404 garbage
Date: Thu, 26 Jan 2023 00:36:59 +0000
Message-ID: <212614.c1404409508@nixpkgs.nixlore.dev>
In-Reply-To: <212614@nixpkgs.nixlore.dev>
References: <212614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212614#issuecomment-1404409508
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, that makes perfect sense, but blimey, it could probably do with some error checking that if it fails it should abort. Network resources are never guaranteed  to be available....
