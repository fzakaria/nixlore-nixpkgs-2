From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.plv8: use default V8
Date: Fri, 28 Oct 2022 10:29:21 +0000
Message-ID: <197161.c1294828072@nixpkgs.nixlore.dev>
In-Reply-To: <197161@nixpkgs.nixlore.dev>
References: <197161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197161#issuecomment-1294828072
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use `postgresqlPackages.plv8` in the commit message so that ofborg can build it automatically.

@ofborg build postgresqlPackages.plv8 postgresqlPackages.plv8.tests postgresql13Packages.plv8.tests
