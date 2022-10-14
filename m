From: "Et7f3" <Et7f3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: exa failed to build on macOS; problem probably with unicode-collaction
Date: Fri, 14 Oct 2022 13:44:37 +0000
Message-ID: <193092.c1279030702@nixpkgs.nixlore.dev>
In-Reply-To: <193092@nixpkgs.nixlore.dev>
References: <193092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193092#issuecomment-1279030702
X-GitHub-Login: Et7f3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you check your nix store state ? `sudo nix-store --verify`
