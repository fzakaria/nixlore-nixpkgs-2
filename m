From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: Remove unused Kernel patches
Date: Mon, 15 Aug 2022 21:59:37 +0000
Message-ID: <180305.c1215904646@nixpkgs.nixlore.dev>
In-Reply-To: <180305@nixpkgs.nixlore.dev>
References: <180305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180305#issuecomment-1215904646
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ajs124 Indeed! Though I think that it’s still worth removing them since there’s no testing that they even work or are necessary on any Kernels that nixpkgs includes, and it’s pretty straightforward and cheap for a downstream consumer to include them themselves (since they’re already not benefiting from any Kernel build cache).
