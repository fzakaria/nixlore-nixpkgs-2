From: "drodriguez" <drodriguez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Fix Darwin SDK module
Date: Sun, 11 Apr 2021 17:57:28 +0000
Message-ID: <118781.c817346583@nixpkgs.nixlore.dev>
In-Reply-To: <118781@nixpkgs.nixlore.dev>
References: <118781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118781#issuecomment-817346583
X-GitHub-Login: drodriguez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl: I am not trying to build any specific Nix package. I am trying to use Cmake to build my own projects (which relate to iOS). The modifications done by Nix makes very complicated to use Apple SDKs for buildings those projects. These modifications should not modify any Cmake behaviour that is used by other Nix packages.
