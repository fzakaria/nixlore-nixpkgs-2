From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] commit format: add optional footer to indicate breaking changes
Date: Mon, 27 Dec 2021 17:51:03 +0000
Message-ID: <152358.c1001675946@nixpkgs.nixlore.dev>
In-Reply-To: <152358@nixpkgs.nixlore.dev>
References: <152358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152358#issuecomment-1001675946
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To elaborate on this a bit: I've noticed that the stable NixOS releases pretty much always seem to be missing some things in their "backwards-incompatible changes" release notes; I don't think I've had a single upgrade in the past 4 years where I *didn't* run into some kind of unexpected breakage in nixpkgs.

My suspicion is that this isn't intentional, but rather that some of the breaking changes are simply forgotten about by the time the release notes are being written, and so it would be helpful to have a consistent way of tracking them, one that automated tooling could pick out of (a segment of) the commit history, thereby aiding release managers in writing comprehensive changelogs.

This suggestion is a first attempt at doing that, in a non-intrusive way, and without being too rigid about the format - it may eventually be interesting to expand on this to eg. mark commits which appear safe for backporting (as that is another often-overlooked thing), but that sort of format specification is probably best left for an RFC once we have a better idea of how people end up using a tag like this in practice.
