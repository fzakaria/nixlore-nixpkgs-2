From: "wesleywright" <wesleywright@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix upstream domain name
Date: Fri, 26 Mar 2021 00:06:40 +0000
Message-ID: <117631.c807778728@nixpkgs.nixlore.dev>
In-Reply-To: <117631@nixpkgs.nixlore.dev>
References: <117631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117631#issuecomment-807778728
X-GitHub-Login: wesleywright
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I haven't tested extensively (and I'm relatively new to Nix and not sure how to use sandboxing for a one-off build with my current setup), but I should note that I didn't change any of the pinned checksums and the build completes successfully. I expect this should have 0 impact on build or runtime behavior (beyond the download succeeding instead of failing).
