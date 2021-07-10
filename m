From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Rhythmbox daap support
Date: Sat, 10 Jul 2021 14:10:57 +0000
Message-ID: <129819.r703503744@nixpkgs.nixlore.dev>
In-Reply-To: <129819@nixpkgs.nixlore.dev>
References: <129819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129819#pullrequestreview-703503744
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am not fan of downgrading `libdmapsharing`. It would be a BC break for external consumers of Nixpkgs and I added it for some other software (only it did not build for so long that I forgot to actually add it as a dependency). You should either create a new `libdmapsharing_3_0` attribute (name based on the API version), override the version inside the Rhythmbox expression, or patch Rhythmbox to work with 4.0 API.
