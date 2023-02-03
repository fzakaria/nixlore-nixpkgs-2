From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bpftrace: 0.16.0 -> 0.17.0
Date: Fri, 03 Feb 2023 04:46:50 +0000
Message-ID: <214001.c1414939408@nixpkgs.nixlore.dev>
In-Reply-To: <214001@nixpkgs.nixlore.dev>
References: <214001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214001#issuecomment-1414939408
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the update!
I've tested bpftrace 0.17 manually as well, doesn't look like there is any problem.

It'd be great to add a test for BTF modules though now bpftrace supports it -- could you cherry-pick the top commit of https://github.com/martinetd/nixpkgs/commits/bpftrace_btf_module ?
