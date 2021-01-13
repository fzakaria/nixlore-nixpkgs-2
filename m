From: "phile314" <phile314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slimserver >= 7.9.2 fails to install plugins due to a missing dependency (Net::HTTPS::NB)
Date: Wed, 13 Jan 2021 11:29:07 +0000
Message-ID: <108617.c759388164@nixpkgs.nixlore.dev>
In-Reply-To: <108617@nixpkgs.nixlore.dev>
References: <108617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108617#issuecomment-759388164
X-GitHub-Login: phile314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think license should be just the same as perl itself: https://github.com/olegwtf/p5-Net-HTTPS-NB/blob/master/lib/Net/HTTPS/NB.pm#L306

And adding a new entry in perl-pacages.nix should be okay, at least it's what I myself have done in the past. As far as I can see, a lot of the perl packages don't have maintainer entries, so maybe it's okay without? Not sure.
