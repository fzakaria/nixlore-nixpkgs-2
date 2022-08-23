From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] perlPackages: Switch to SRI hashes, add `hash` support to bootstrap fetchurl, bump minimal nix version
Date: Tue, 23 Aug 2022 13:30:39 +0000
Message-ID: <187884.c1224081109@nixpkgs.nixlore.dev>
In-Reply-To: <187884@nixpkgs.nixlore.dev>
References: <187884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187884#issuecomment-1224081109
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh there are no hashes shown on [metacpan](https://metacpan.org/pod/Perl::Destruct::Level) as far as I can tell, although they can be obtained [using the API](https://fastapi.metacpan.org/v1/release/Perl-Destruct-Level).
I have no personal opinion on this as I doubt there are people actively comparing the hashes between nixpkgs and metacpan (although @stigtsp and @zakame may have a different opinion). The gain in consistency is worth it in my opinion as there is no user interface that would show the hash in question. Somebody crawling the API can easily format the hash as well to get the correct format.

Also, the Perl package set has not been updated in a long time, but the tool that @stigtsp is devloping to do that in the future [uses SRI hashes as well](https://github.com/stigtsp/nix-update-cpan/blob/main/nix-update-cpan.pl#L554-L557).

**Edit**: Sorry @stig, I pinged the wrong stig :(
