From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cairomm_1_16: fix darwin build
Date: Fri, 14 May 2021 20:51:17 +0000
Message-ID: <123020.c841497241@nixpkgs.nixlore.dev>
In-Reply-To: <123020@nixpkgs.nixlore.dev>
References: <123020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123020#issuecomment-841497241
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, could this be related to the darwin sandbox? My local build was without sandboxing.

If so, is it crude if we just disable tests on darwin?
