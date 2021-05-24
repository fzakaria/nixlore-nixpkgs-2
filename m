From: "t0yv0" <t0yv0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pulumi-bin: 3.1.0 -> 3.3.0
Date: Mon, 24 May 2021 13:47:19 +0000
Message-ID: <123900.c847054006@nixpkgs.nixlore.dev>
In-Reply-To: <123900@nixpkgs.nixlore.dev>
References: <123900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123900#issuecomment-847054006
X-GitHub-Login: t0yv0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing as duplicate of #123625 

@mausch my PR and @austinbutler have the same hashes, what happened here. Let me try to rebuild on linux. Hm, nope, rebuilds cleanly..

It is quite concerning. Did you happen to observe a state where the binary at https://get.pulumi.com/releases/sdk/pulumi-v3.3.0-linux-x64.tar.gz got updated in place? We had this issue once before but I believe we followed up and fixed the problem (I work at Pulumi).
