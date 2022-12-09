From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] resholve: add usable (overridden) python27
Date: Fri, 09 Dec 2022 17:10:31 +0000
Message-ID: <204023.c1344551911@nixpkgs.nixlore.dev>
In-Reply-To: <204023@nixpkgs.nixlore.dev>
References: <204023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204023#issuecomment-1344551911
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, we use unsupported versions of compilers for a lots of things here in nixpkgs. I just recently discover we do the same for OpenJDK (we will use the `openjdk13` to bootstrap `openjdk14`, same for `openjdk15`, and this continues until we get to a modern supported version). This was never an issue, and `openjdk13` has way more known security issues then Python 2.7 ever had.

Not sure why Python 2 gets a different treatment. We are basically doing the same thing as we do with `openjdk` here, marking outdated versions as EOL and only allowing it for build purposes.
