From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writePSQLFile: init
Date: Mon, 19 Sep 2022 17:17:39 +0000
Message-ID: <191090.c1251313542@nixpkgs.nixlore.dev>
In-Reply-To: <191090@nixpkgs.nixlore.dev>
References: <191090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191090#issuecomment-1251313542
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm @SuperSandro2000 I've refactored this function in order to use `psql` and the `postgresqlTestHook` instead of some perl script (pgformatter). This also solves some of Sandro's nativeBuildInputs/hostplatform concerns. Please review this instead :D
