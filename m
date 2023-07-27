From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add derivation for firefox-bin on macOS
Date: Thu, 27 Jul 2023 18:32:42 +0000
Message-ID: <194908.c1654202357@nixpkgs.nixlore.dev>
In-Reply-To: <194908@nixpkgs.nixlore.dev>
References: <194908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194908#issuecomment-1654202357
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Enzime that bug happens due to the specific way they chose to go about it. It'd be better to do that in all-packages IMO i.e. `if stdenv.isDarwin then callPackage ../path/to/spotify/darwin.nix { } else callPackage ../path/to/spotify { };`
