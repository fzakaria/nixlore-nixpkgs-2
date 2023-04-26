From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Coredns add plugins
Date: Wed, 26 Apr 2023 01:50:00 +0000
Message-ID: <205649.c1522645292@nixpkgs.nixlore.dev>
In-Reply-To: <205649@nixpkgs.nixlore.dev>
References: <205649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205649#issuecomment-1522645292
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this. We are also in need of this feature. However, as written, this design is not reproducible. I think we need to find a solution that at least tries to maintain reproducibility, even if it can't guarantee it. That would probably require pinning each plugin separately and somehow injecting it into the vendored coredns src right before the build.
