From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openjdk15: broken build
Date: Sat, 27 Feb 2021 02:01:36 +0000
Message-ID: <114495.c786984232@nixpkgs.nixlore.dev>
In-Reply-To: <114495@nixpkgs.nixlore.dev>
References: <114495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114495#issuecomment-786984232
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this is related to jspawnhelper and the extra wrappers added to adoptopenjdk-bin-14 (the bootstrap jdk for openjdk-15) in 714eca69 (#107784)? My computer is slow so I can't really check.

cc @taku0
