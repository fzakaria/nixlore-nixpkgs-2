From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uvicorn: 0.17.5 -> 0.17.6
Date: Tue, 07 Jun 2022 00:32:10 +0000
Message-ID: <174783.c1148067957@nixpkgs.nixlore.dev>
In-Reply-To: <174783@nixpkgs.nixlore.dev>
References: <174783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174783#issuecomment-1148067957
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allowing tests to be run in these small portions was the compromise we reached to prevent python maintainers from getting massively annoyed when they had to build home-assistant tests when one of its 650+ dependencies was touched.

Inflating the rebuild count is really just a nuisance and the smaller issue here.
