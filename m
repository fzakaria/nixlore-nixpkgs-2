From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] firefox: add PGO support
Date: Tue, 13 Jul 2021 15:57:41 +0000
Message-ID: <129503.c879208525@nixpkgs.nixlore.dev>
In-Reply-To: <129503@nixpkgs.nixlore.dev>
References: <129503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129503#issuecomment-879208525
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as a compromise, maybe we can pregenerate pgo data as part of an update script? that way it's still reproducible but we're not dependent on mozilla for it and can use up-to-date versions of rust and llvm
