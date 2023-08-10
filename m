From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.generators: add toTOML
Date: Thu, 10 Aug 2023 12:46:08 +0000
Message-ID: <243390.c1673151083@nixpkgs.nixlore.dev>
In-Reply-To: <243390@nixpkgs.nixlore.dev>
References: <243390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243390#issuecomment-1673151083
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * We could make sure that all formats have the generation tooling as a runtime dependency somehow (`lib.addContextFrom`? Though that's hacky..)

You mean config files would depend on the tools used to generate them?  That would be bad news for people trying to make small, immutable systems.  But you could just include all the tools in the default NixOS configuration, rather than resorting to hacks to add unnecessary dependencies.
