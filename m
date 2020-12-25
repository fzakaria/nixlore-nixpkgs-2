From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: fix cross-compilation with CGO_ENABLED=1
Date: Fri, 25 Dec 2020 18:49:01 +0000
Message-ID: <107553.c751281214@nixpkgs.nixlore.dev>
In-Reply-To: <107553@nixpkgs.nixlore.dev>
References: <107553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107553#issuecomment-751281214
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> IIRC I copied it from the buildGoPackage function without giving it much thought. I'm not sure why it's this way either.

Ah, sorry I missed the renaming involved. It does indeed in fact go back to faa5dccab86f599c4d4c0c74aa43ddc352fe9fd9, and my suggested fix was made on the `buildGoPackage` side in 6a27d63a882d1daecd1dce9e61135ccea3b0696e.
