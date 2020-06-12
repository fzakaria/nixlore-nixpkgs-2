From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openresty: disable perl module by default
Date: Fri, 12 Jun 2020 05:02:31 +0000
Message-ID: <89344.c643066288@nixpkgs.nixlore.dev>
In-Reply-To: <89344@nixpkgs.nixlore.dev>
References: <89344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89344#issuecomment-643066288
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c I'm still confused sorry. The motivation for all of this, like I explained in the PR, is that I can't check for `perl==null`, because openresty depends on perl at build time (./configure is written in perl).
