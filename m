From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] box64: 0.1.8 -> 0.2.0, add passthru.updateScript
Date: Tue, 13 Dec 2022 19:39:56 +0000
Message-ID: <205947.c1349593292@nixpkgs.nixlore.dev>
In-Reply-To: <205947@nixpkgs.nixlore.dev>
References: <205947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205947#issuecomment-1349593292
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I see you already tried to bump it and ran into the new test failures on x86_64... oops: https://github.com/ptitSeb/box64/issues/454

Did some remote bisecting. First bad commit is https://github.com/ptitSeb/box64/commit/987a66309445dc720a551dade7f52beda28af0c5, but it started working again at https://github.com/ptitSeb/box64/commit/3819aecf078fcf47b2bc73713531361406a51895. I'll try `fetchpatch`ing that, let's see if ofborg agrees.
