From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pipInstallHook: avoid producing wrong direct_url.json file
Date: Mon, 15 May 2023 20:43:15 +0000
Message-ID: <229472.c1548547006@nixpkgs.nixlore.dev>
In-Reply-To: <229472@nixpkgs.nixlore.dev>
References: <229472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229472#issuecomment-1548547006
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libarchive` tests work file for me on `x86_64-linux`. Does failure consistently fail for you? I wonder if it's dependent on the filesystem for `/tmp`. You can disable `doCheck` for `libarchive` locally to get past it's failure.
