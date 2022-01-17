From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package conflict: python packages & docker-compose
Date: Mon, 17 Jan 2022 17:10:53 +0000
Message-ID: <155373.c1014746647@nixpkgs.nixlore.dev>
In-Reply-To: <155373@nixpkgs.nixlore.dev>
References: <155373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/155373#issuecomment-1014746647
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

use `(python39.withPackages(ps: with ps; [ psycopg2 ]))` instead. That way, you have an interpreter that knows where to find its packages.
