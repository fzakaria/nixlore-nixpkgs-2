From: "evanrichter" <evanrichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Draft: oneVPL for intel gpu
Date: Tue, 31 Oct 2023 15:03:23 +0000
Message-ID: <242359.c1787399991@nixpkgs.nixlore.dev>
In-Reply-To: <242359@nixpkgs.nixlore.dev>
References: <242359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242359#issuecomment-1787399991
X-GitHub-Login: evanrichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you want to avoid rebuilds, keep libmfx and put the vpx enable behind an `optionals` (with separate patch to staging removing the `optionals` again).

I think I know what you mean. I'll try it. Can those two commits be in the same Pr?

Also ofborg tagging may be delayed, but I thought it was my intel-media-sdk commit that added all the rebuilds. As a user, it makes more sense for ffmpeg to be the root of the rebuilds however
