From: "phlip9" <phlip9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] sgx-sdk: 2.16 -> 2.21
Date: Sat, 16 Sep 2023 00:56:52 +0000
Message-ID: <254845.c1722086582@nixpkgs.nixlore.dev>
In-Reply-To: <254845@nixpkgs.nixlore.dev>
References: <254845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254845#issuecomment-1722086582
X-GitHub-Login: phlip9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~`ofborg` is skipping the automated tests b/c the nixpkgs config needs `permittedInsecurePackages = [ "openssl-1.1.1w" ];` or `NIXPKGS_ALLOW_INSECURE=1`. Is there some way to add one of these to the `ofborg` eval?~~

EDIT: we've since updated OpenSSL to non-EOL v3
