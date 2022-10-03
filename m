From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] python3Packages: Use buildPythonPackage within the package set
Date: Mon, 03 Oct 2022 10:00:59 +0000
Message-ID: <194100.c1265210639@nixpkgs.nixlore.dev>
In-Reply-To: <194100@nixpkgs.nixlore.dev>
References: <194100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194100#issuecomment-1265210639
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! I noticed also an increasing amount of applications sneaking into the package set. Good to have this cleared out.

Note we could add a test in the fix point of `python-packages` to ensure all derivations are packages and not applications.
