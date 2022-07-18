From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-bootstrap-tools: add pbzx and tbd tools on x86_64-darwin
Date: Mon, 18 Jul 2022 20:38:34 +0000
Message-ID: <181550.c1188285196@nixpkgs.nixlore.dev>
In-Reply-To: <181550@nixpkgs.nixlore.dev>
References: <181550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181550#issuecomment-1188285196
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I need this for the SDK bump too so I think it's fine. Maybe you can at least cherry pick [this commit](https://github.com/NixOS/nixpkgs/commit/61fb0817fc75e519486694123e3b15b4907af8f1) too? It adds `print-reexports` to the bootstrap-tools, which I needed to be able to mix and match SDK and source releases. That way we can avoid bumping the bootstrap-tools just to add another utility.

This is done. I’ve cherry-picked that commit. Unfortunately, it looks like the TBD tools are still needed for the 11.0 SDK bootstrap (see my other reply for the specific error message).
