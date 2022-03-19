From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fetchurl: Allow passing curl options with spaces
Date: Sat, 19 Mar 2022 00:05:00 +0000
Message-ID: <164662.c1072896767@nixpkgs.nixlore.dev>
In-Reply-To: <164662@nixpkgs.nixlore.dev>
References: <164662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164662#issuecomment-1072896767
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pennae It's only a warning, but I fixed it now. I don't think it's a problem since it's not an error. Regarding having two parameters, I'm thinking that we could reunify these in the future, once nobody uses the list semantics of `curlOpts` anymore.
