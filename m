From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtool: drop unused auto* dependencies
Date: Mon, 16 Jan 2023 21:17:04 +0000
Message-ID: <210118.c1384559782@nixpkgs.nixlore.dev>
In-Reply-To: <210118@nixpkgs.nixlore.dev>
References: <210118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210118#issuecomment-1384559782
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you apply local patches to `libtool` by chance? That could trigger manual rebuilds. If you want to do it locally you might need to pull in extra depends to rebuild docs (or ad a similar `touch` hack to avoid the extra depends).
