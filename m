From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build2: split out dependencies
Date: Sat, 25 Sep 2021 21:17:53 +0000
Message-ID: <139347.c927184099@nixpkgs.nixlore.dev>
In-Reply-To: <139347@nixpkgs.nixlore.dev>
References: <139347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139347#issuecomment-927184099
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I can do that. Build2.bootstrap references build2's passthru, so I think build2+build2.bootstrap+libbutl would all have to be added in a single commit at the start for them to pass eval. But all the other packages can be added in separate followup commits if that would be clearer.
