From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: Fix pkg-config files
Date: Wed, 30 Mar 2022 17:32:17 +0000
Message-ID: <166412.r926485723@nixpkgs.nixlore.dev>
In-Reply-To: <166412@nixpkgs.nixlore.dev>
References: <166412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166412#pullrequestreview-926485723
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been fixed on the rdma-cores master branch:
https://github.com/linux-rdma/rdma-core/blob/master/buildlib/template.pc.in
Maybe add a comment, that this can be removed at version 40.0?
Alternative you could make a patch: the advantage is that it fails after the next update.
