From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openwebrx: 1.1.0 -> 1.2.0
Date: Thu, 23 Jun 2022 12:07:25 +0000
Message-ID: <178336.r1016882933@nixpkgs.nixlore.dev>
In-Reply-To: <178336@nixpkgs.nixlore.dev>
References: <178336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178336#pullrequestreview-1016882933
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please set meta.maintainer everywhere. Maybe we can set some to c3d2 team after that PR is merged.

The python3Packages* packages should all get a pythonImportsCheck.

I am not sure about the propagatedBuildInputs outside of pythonPackages. Are they required to compile or at runtime? Could we use a wrapper instead?
