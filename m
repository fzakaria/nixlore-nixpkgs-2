From: "truh" <truh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetty: 11.0.16 -> 12.0.1
Date: Mon, 30 Oct 2023 08:18:18 +0000
Message-ID: <260194.c1784689893@nixpkgs.nixlore.dev>
In-Reply-To: <260194@nixpkgs.nixlore.dev>
References: <260194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260194#issuecomment-1784689893
X-GitHub-Login: truh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Jetty 12 upgrade come with some breaking changes leading plantuml-server to fail. https://github.com/NixOS/nixpkgs/issues/262893

I don't know how to fix these problems other than downgrading Jetty, would it be possible to add a Jetty 11 package?
