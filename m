From: "gbpdt" <gbpdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apache-airflow: 2.3.4 -> 2.4.1
Date: Mon, 17 Oct 2022 16:49:34 +0000
Message-ID: <194113.c1281163251@nixpkgs.nixlore.dev>
In-Reply-To: <194113@nixpkgs.nixlore.dev>
References: <194113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194113#issuecomment-1281163251
X-GitHub-Login: gbpdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> W tests seem to work if the `checkPhase` is turned into a `preCheck` and the `export HOME=$(mktemp -d)` is moved to the end of the `postInstall` (because it needs to be set before the `pythonImportsCheck` phase)

Thanks, will try to remember to incorporate this in a future update.
