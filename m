From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchPypi -> fetchFromPyPI
Date: Sun, 16 Jan 2022 14:45:36 +0000
Message-ID: <146564.c1013889000@nixpkgs.nixlore.dev>
In-Reply-To: <146564@nixpkgs.nixlore.dev>
References: <146564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146564#issuecomment-1013889000
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I much rather have a function that returns the url that can then be passed to `fetchurl`. 

Something like `fetchurl {url = generatePyPIUrl {...}}`?
