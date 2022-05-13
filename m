From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: move matrix services into their category
Date: Fri, 13 May 2022 12:19:20 +0000
Message-ID: <172819.c1125996700@nixpkgs.nixlore.dev>
In-Reply-To: <172819@nixpkgs.nixlore.dev>
References: <172819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172819#issuecomment-1125996700
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could do something like `services.matrix.(synapse|conduit)`, but we don't really do that for anything else, like http, smtp, sql, etc. And that could be done in a backwards-compatible manner with `mkRenamedOptionModule`.
