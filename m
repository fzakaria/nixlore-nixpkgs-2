From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lowdown: Split out "bin" and "man" outputs
Date: Fri, 04 Sep 2020 23:47:43 +0000
Message-ID: <97070.c687475973@nixpkgs.nixlore.dev>
In-Reply-To: <97070@nixpkgs.nixlore.dev>
References: <97070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97070#issuecomment-687475973
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sternenseemann you are saying `.so` are in `dev`? or just `.a`?  I see. Well that definitely is unidiomatic, shared objects should always be in `out` or `lib`. That does mean my PR needs more work, however.
