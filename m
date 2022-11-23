From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix callHackageDirect hash on nix 2.3
Date: Wed, 23 Nov 2022 23:34:22 +0000
Message-ID: <202583.c1325770981@nixpkgs.nixlore.dev>
In-Reply-To: <202583@nixpkgs.nixlore.dev>
References: <202583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202583#issuecomment-1325770981
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tend to reject this change: It makes something you are used to already a bit less annoying (I personally use Nix 2.3 after all), but has the potential to complicate making changes in the future in case we want to retain this feature (i.e. if we add support for passing `hash`, `sha512` etc.).

Do other fetchers in nixpkgs have a similar shim for Nix 2.3?
