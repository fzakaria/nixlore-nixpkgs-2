From: "centromere" <centromere@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] zcash: 5.3.0 -> 5.4.2
Date: Fri, 17 Feb 2023 01:37:53 +0000
Message-ID: <216422.c1433975392@nixpkgs.nixlore.dev>
In-Reply-To: <216422@nixpkgs.nixlore.dev>
References: <216422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216422#issuecomment-1433975392
X-GitHub-Login: centromere
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teor2345 Those Makefiles aren't used when building with Nix because, when invoked, `make` would access the Internet and violate reproducibility.
