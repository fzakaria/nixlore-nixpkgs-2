From: "sanderhollaar" <sanderhollaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NSD DNSSec broken after BIND 9.18.0
Date: Sun, 16 Oct 2022 16:33:57 +0000
Message-ID: <169442.c1280004360@nixpkgs.nixlore.dev>
In-Reply-To: <169442@nixpkgs.nixlore.dev>
References: <169442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169442#issuecomment-1280004360
X-GitHub-Login: sanderhollaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the pointer to OpenDNSSEC! Can't believe I've missed that. The wiki at https://wiki.opendnssec.org/ indeed gives a 503 atm but that might have no relation with the state of the project itself.

It seems that in NixOS only the LDNS library (and the binary 'drill') is built, not the example tools that are included in the source: https://www.nlnetlabs.nl/projects/ldns/documentation/  These example tools might actually be of use: I had to install 'bind' now for tools like 'dnssec-keygen'.

I'll give it a try next week, and get back if I have something to show.
