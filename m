From: "r2r-dev" <r2r-dev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel_5: init at 5.0.0
Date: Tue, 25 Jan 2022 02:39:08 +0000
Message-ID: <156110.c1020751928@nixpkgs.nixlore.dev>
In-Reply-To: <156110@nixpkgs.nixlore.dev>
References: <156110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156110#issuecomment-1020751928
X-GitHub-Login: r2r-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should be good now. I had to disable layering checks in order to resolve build errors on darwin.
https://github.com/grpc/grpc/blob/6d96a2221d1f9377a94d20fb0a8823db9e8c9667/BUILD#L27
https://github.com/bazelbuild/bazel/commit/8b9f74649512ee17ac52815468bf3d7e5e71c9fa

Compilation succeeded on my Monterey based x86_64-darwin builder.
