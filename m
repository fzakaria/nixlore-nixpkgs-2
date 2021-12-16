From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muparser: 2.2.3 -> 2.3.2
Date: Thu, 16 Dec 2021 23:41:27 +0000
Message-ID: <150912.c996278696@nixpkgs.nixlore.dev>
In-Reply-To: <150912@nixpkgs.nixlore.dev>
References: <150912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150912#issuecomment-996278696
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like it just needs `llvmPackages.openmp` supplied to `buildInputs` in the darwin case. Builds for me then.
