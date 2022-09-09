From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: store dist (wheel/sdist) in dist output
Date: Fri, 09 Sep 2022 13:07:12 +0000
Message-ID: <190487.c1241955360@nixpkgs.nixlore.dev>
In-Reply-To: <190487@nixpkgs.nixlore.dev>
References: <190487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190487#issuecomment-1241955360
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes something expects the output to be built before our phase is executed. Moved to preFixupPhases.
