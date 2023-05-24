From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb_toolkit 1.14.0 -> 1.16.0
Date: Wed, 24 May 2023 20:23:02 +0000
Message-ID: <231265.c1561878974@nixpkgs.nixlore.dev>
In-Reply-To: <231265@nixpkgs.nixlore.dev>
References: <231265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231265#issuecomment-1561878974
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

indeed those are failing, I didn't expect this dependency to be used much on darwin, but I could be wrong.
The error is ` ld: symbol(s) not found for architecture x86_64`
I have never been able to figure out this error.
Do you prefer to revert this change ?
