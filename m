From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: add "fetchConfigured" for fetching only things required for the build
Date: Sat, 11 Jul 2020 14:05:27 +0000
Message-ID: <92302.c657068212@nixpkgs.nixlore.dev>
In-Reply-To: <92302@nixpkgs.nixlore.dev>
References: <92302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92302#issuecomment-657068212
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I meant, while flipping the default, also getting rid of the now obsolete "cleanup commands" in `fetchAttrs.preInstall`.

Happy to leave this as a follow-up, too, but I assume it'd clean up many footguns and do a great deal w.r.t. changing hashes.
