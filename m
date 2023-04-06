From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coq: add support for -native-compiler yes
Date: Thu, 06 Apr 2023 16:46:17 +0000
Message-ID: <224110.c1499346201@nixpkgs.nixlore.dev>
In-Reply-To: <224110@nixpkgs.nixlore.dev>
References: <224110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224110#issuecomment-1499346201
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change to compcert is wrong.

Also you may want to fix #34657 before (possible fixes include: resolve the path to the compilers at (coq) build time; wrap the coq binaries).
