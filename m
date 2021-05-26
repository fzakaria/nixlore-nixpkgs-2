From: "jljusten" <jljusten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inkscape: 1.0.2 -> 1.1
Date: Wed, 26 May 2021 06:50:16 +0000
Message-ID: <124333.c848513802@nixpkgs.nixlore.dev>
In-Reply-To: <124333@nixpkgs.nixlore.dev>
References: <124333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124333#issuecomment-848513802
X-GitHub-Login: jljusten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar: Yep, your suggested changes allow the lib2geom link to work. Thanks!

Hopefully I addressed all the other suggestions you made too.

I did have a slight concern about the lib2geom version, as I mentioned here: https://gitlab.com/inkscape/lib2geom/-/merge_requests/48#note_584835008

Nevertheless, I upgraded lib2geom to the 1.1 tagged version, even though it doesn't 100% match what the inkscape 1.1 used.
