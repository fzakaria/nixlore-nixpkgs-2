From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.pydantic: 1.10.9 -> 2.0.3
Date: Thu, 20 Jul 2023 23:36:01 +0000
Message-ID: <244564.c1644787817@nixpkgs.nixlore.dev>
In-Reply-To: <244564@nixpkgs.nixlore.dev>
References: <244564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244564#issuecomment-1644787817
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We cannot support multiple versions of the same package, because PYTHONPATHs only ever support one version. And since the PYTHONPATH gets cobbled together transitively this is very likely to happen, especially for popular packages like pydantic.

It's going to have to be either one or the other, not both.
