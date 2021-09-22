From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/trafficserver: avoid builtins.readFile
Date: Wed, 22 Sep 2021 17:18:20 +0000
Message-ID: <138964.r761199723@nixpkgs.nixlore.dev>
In-Reply-To: <138964@nixpkgs.nixlore.dev>
References: <138964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138964#pullrequestreview-761199723
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks.

> depending on derivation as inputs is considered bad practice and should be avoided.

Embarrassingly, it's the first I've heard of this issue. I assume the reason for this is to avoid triggering builds when running checks and generating docs for the module?

Reviewed-by: midchildan <midchildan@users.noreply.github.com>
