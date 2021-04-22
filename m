From: "progval" <progval@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mrustc: init at 0.9
Date: Thu, 22 Apr 2021 14:53:21 +0000
Message-ID: <113817.c824912819@nixpkgs.nixlore.dev>
In-Reply-To: <113817@nixpkgs.nixlore.dev>
References: <113817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113817#issuecomment-824912819
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc It's partially parallel, but its bottleneck is by far the compilation of `rustc` (the main crate) by mrustc, which is not parallelizable
