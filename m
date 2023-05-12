From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: default to version 3 of Dune
Date: Fri, 12 May 2023 10:42:23 +0000
Message-ID: <231405.c1545543924@nixpkgs.nixlore.dev>
In-Reply-To: <231405@nixpkgs.nixlore.dev>
References: <231405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231405#issuecomment-1545543924
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But, is it considered a breaking change?

dune 3 should be fully backwards compatible with dune 2, so this should in theory be safer since the other way around is not true.
