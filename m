From: "mholt" <mholt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] {caddy2,h2o}: use hash of path as ETag in Nix store (take 2)
Date: Fri, 26 May 2023 14:55:15 +0000
Message-ID: <222354.c1564516008@nixpkgs.nixlore.dev>
In-Reply-To: <222354@nixpkgs.nixlore.dev>
References: <222354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222354#issuecomment-1564516008
X-GitHub-Login: mholt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (which it's https://github.com/caddyserver/caddy/pull/5556#discussion_r1205875109, and the rest of this comment is conditional on that, since otherwise we need to do something ourselves regardless),

It can happen, it just needs to be done in a ResponseWriterWrapper.

Anyway, it sounds like we're close to a solution that works for both projects.
