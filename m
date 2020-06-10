From: "kloenk" <kloenk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonotic: fix a couple of bugs
Date: Wed, 10 Jun 2020 07:10:29 +0000
Message-ID: <90019.c641779204@nixpkgs.nixlore.dev>
In-Reply-To: <90019@nixpkgs.nixlore.dev>
References: <90019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90019#issuecomment-641779204
X-GitHub-Login: kloenk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Freetype is not marked missing via ldd. Will it help to supply it as build input, or is there some type of compile flag to include it?

How to build source/d0_blind_id? is the key available in the source so we can just copy it?

I would like to stay with a build from source, and also don't include the xonotic data in the cache because it would get massive.
