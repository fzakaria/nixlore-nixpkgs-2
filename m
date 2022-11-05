From: "BBBSnowball" <BBBSnowball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hedgedoc: 1.9.4 -> 1.9.5
Date: Sat, 05 Nov 2022 03:51:39 +0000
Message-ID: <198754.c1304394129@nixpkgs.nixlore.dev>
In-Reply-To: <198754@nixpkgs.nixlore.dev>
References: <198754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198754#issuecomment-1304394129
X-GitHub-Login: BBBSnowball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is running HedgeDoc with NodeJS 18 on my system. They changed this wording from ">=16" to "Node 18 is NOT supported."
https://github.com/hedgedoc/hedgedoc/compare/1.9.4...1.9.5#diff-28a940e1f5c7a976526b9437278b5ad3f3b60dad38c138b1dbf4fcdc6683fe77

This seems to be due to ["dependency problems"](https://github.com/hedgedoc/hedgedoc/commit/98e9616af870dc6f2c79725741091c85f166f065) and we don't seem to run into those so that part is probably fine (but I ran into a similar issue as Mrmaxmeier). I haven't noticed any problems due to Node 18, yet.
