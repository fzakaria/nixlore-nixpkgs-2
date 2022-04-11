From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apsw: 3.37.0-r1 -> 3.38.1-r1
Date: Mon, 11 Apr 2022 16:41:37 +0000
Message-ID: <168071.c1095288018@nixpkgs.nixlore.dev>
In-Reply-To: <168071@nixpkgs.nixlore.dev>
References: <168071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168071#issuecomment-1095288018
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really have any knowledge of Python or how we package Python packages, but given that `setup.py test` is deprecated and we want to move away from it eventually (https://github.com/NixOS/nixpkgs/issues/71897 https://github.com/NixOS/nixpkgs/issues/124050) do you think it would make sense to explicitly define the `checkPhase` with a call to `setup.py test` and with a small comment for the rationale of why this is being used (along the same lines as you did in this PR description).
