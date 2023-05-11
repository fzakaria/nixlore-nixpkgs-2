From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb_toolkit 1.14.0 -> 1.16.0
Date: Thu, 11 May 2023 12:06:53 +0000
Message-ID: <231265.c1543878269@nixpkgs.nixlore.dev>
In-Reply-To: <231265@nixpkgs.nixlore.dev>
References: <231265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231265#issuecomment-1543878269
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried building timescaledb_toolkit for pg15 and 14 in the same nixshell given to me by the nixpkgs-review and I can confirm that they both built, the failures seem to be a result of the multiple builds at the same time.
