From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce -frandom-seed
Date: Sun, 01 Nov 2020 18:43:59 +0000
Message-ID: <102251.c720133612@nixpkgs.nixlore.dev>
In-Reply-To: <102251@nixpkgs.nixlore.dev>
References: <102251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102251#issuecomment-720133612
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 Would be nice if you can give us some feedback on this. This effectively made derivations more reproducible. It solves all of the cases where e.g. symbol ordering in the build result would be random across rebuilds. This was discovered why looking at the current state of https://r13y.com and the `rsync` derivation.
