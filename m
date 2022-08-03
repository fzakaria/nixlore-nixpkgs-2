From: "2gn" <2gn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkmm4: skip check on darwin
Date: Wed, 03 Aug 2022 01:10:08 +0000
Message-ID: <183983.c1203370826@nixpkgs.nixlore.dev>
In-Reply-To: <183983@nixpkgs.nixlore.dev>
References: <183983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183983#issuecomment-1203370826
X-GitHub-Login: 2gn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What was the error? Is there no easy way to fix it?

It fails to build package `xvfb-run`, which seems to work only on X environment.
