From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] python3Packages.qiskit: 0.20.0 -> 0.23.1, update dependencies & subpackages
Date: Wed, 11 Nov 2020 17:11:46 +0000
Message-ID: <100007.c725546418@nixpkgs.nixlore.dev>
In-Reply-To: <100007@nixpkgs.nixlore.dev>
References: <100007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100007#issuecomment-725546418
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer it's still marked as draft for that reason. Those failures are b/c I updated the version of ``qiskit-aqua`` in advance of them releasing a new version of the metapackage. The metapackage checks that the subpackages have the correct version (which is now greater than expected), hence the failure. I'm waiting for the new metapackage release probably this week.
