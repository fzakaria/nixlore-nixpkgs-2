From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages: use libcxxrt on FreeBSD
Date: Tue, 24 Jan 2023 20:19:35 +0000
Message-ID: <211230.c1402579918@nixpkgs.nixlore.dev>
In-Reply-To: <211230@nixpkgs.nixlore.dev>
References: <211230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211230#issuecomment-1402579918
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to be less stringy based on a suggestion from @Ericson2314 on Matrix.  We now pass `cxxabi` around as a package, and look at its `pname` when necessary to tell them apart, rather than passing a string around and trying to map it back to a packag.
