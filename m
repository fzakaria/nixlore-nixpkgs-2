From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jsoncpp: enable static and USING_SECURE_MEMORY
Date: Thu, 31 Mar 2022 07:26:30 +0000
Message-ID: <166415.c1084196246@nixpkgs.nixlore.dev>
In-Reply-To: <166415@nixpkgs.nixlore.dev>
References: <166415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166415#issuecomment-1084196246
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder if it would be better to only build the shared libraries by default, 

@alyssais this is still the case.

when building the jsoncpp stuff via pkgsStatic, we would need these changes anyway.

Currently i wouldn't want to impose on a developer to have to go through the pkgsStatic route to quickly get a shared-and-static version of this lib, as pkgsStatic seems to be designed to go the full everything-is-static-route with musl etc, but i work on projects which want specific libs linked statically (for various reasons).
