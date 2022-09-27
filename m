From: "Net-Mist" <Net-Mist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] austin: init at version 3.3.0
Date: Tue, 27 Sep 2022 07:24:54 +0000
Message-ID: <162990.c1259093509@nixpkgs.nixlore.dev>
In-Reply-To: <162990@nixpkgs.nixlore.dev>
References: <162990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162990#issuecomment-1259093509
X-GitHub-Login: Net-Mist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My NixOS machine is at home so I can't try this out right now, but I think it's because Ubuntu has python3 in PATH (and that test shells out to python3 behind the scenes) while NixOS doesn't by default. Maybe this could be fixed by adding Python 3 as a (build? test?) package dependency?

Good point ! I added python3 in nativeBuildInputs. If someone with NixOS could test it would be super !
