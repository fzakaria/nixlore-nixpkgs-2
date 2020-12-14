From: "borkdude" <borkdude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graalvm-ce-20.2.0 -> 20.3.0 + darwin support.
Date: Mon, 14 Dec 2020 11:34:53 +0000
Message-ID: <105815.c744380890@nixpkgs.nixlore.dev>
In-Reply-To: <105815@nixpkgs.nixlore.dev>
References: <105815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105815#issuecomment-744380890
X-GitHub-Login: borkdude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So overriding that library to the GraalVM version you want to use, should solve the main problem. But this will require you to make your own uberjars and not depend on the one that is distributed on Github releases.
