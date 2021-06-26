From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] Shell changes towards enabling an alternative shell (backward compatible with bash)
Date: Sat, 26 Jun 2021 18:17:14 +0000
Message-ID: <127736.c869042029@nixpkgs.nixlore.dev>
In-Reply-To: <127736@nixpkgs.nixlore.dev>
References: <127736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127736#issuecomment-869042029
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada I think the next step would be to benchmark a boostrap build and compare bash vs osh. To get a sense if it's worth pursuing that effort. Even if the stdenv doesn't get switched to osh, I think it's worth merging most of these fixes as they make the stdenv overall cleaner.
