From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moon: v1.5.1
Date: Sun, 14 May 2023 07:21:52 +0000
Message-ID: <229867.c1546828818@nixpkgs.nixlore.dev>
In-Reply-To: <229867@nixpkgs.nixlore.dev>
References: <229867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229867#issuecomment-1546828818
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flemzord I tried to package this some time ago and IIRC `moon` tried to bring its own nodejs toolchain (downloads from the internet) which do not work on NixOS since those nodejs binaries are not patched - making the package almost useless on NixOS. Has anything changed in that regard?
