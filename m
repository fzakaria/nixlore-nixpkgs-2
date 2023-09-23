From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/python: use python3Packages instead of python3.pkgs
Date: Sat, 23 Sep 2023 09:00:49 +0000
Message-ID: <256816.c1732259634@nixpkgs.nixlore.dev>
In-Reply-To: <256816@nixpkgs.nixlore.dev>
References: <256816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256816#issuecomment-1732259634
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion we should have `withPackages` and `buildEnv` available first in the packages set. Then we can change all occurrences. Having some in one form, others in another will be confusing.
