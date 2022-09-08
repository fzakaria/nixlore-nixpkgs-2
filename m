From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rmfakecloud: build the web ui
Date: Thu, 08 Sep 2022 01:34:16 +0000
Message-ID: <189639.c1240115613@nixpkgs.nixlore.dev>
In-Reply-To: <189639@nixpkgs.nixlore.dev>
References: <189639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189639#issuecomment-1240115613
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> could you make the packages for the server and the web UI share the same source? (To avoid any chance of version mismatch when updating the package in the future).

Which won't be far, 0.0.9 update in the pipes : https://github.com/NixOS/nixpkgs/pull/190166 :) (EDIT: and already merged just now)

I'm really scared of node stuff after tons of troubles with cryptpad (currently can't upgrade one of my systems due to it...), so just one question from me: how is one supposed to update the yarn cache/lock thing? Same as package rebuild with a bad hash and fix the hash should just work™?

That aside I don't need the webui at all here (using curl directly when needed), but I guess this makes sense to keep on by default; it's not like it adds extra endpoints... Thanks for this work!
