From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zstd is pulling gcc as a runtime dependency causing curl package to be bigger than needed
Date: Fri, 05 May 2023 10:19:10 +0000
Message-ID: <229921.c1536043261@nixpkgs.nixlore.dev>
In-Reply-To: <229921@nixpkgs.nixlore.dev>
References: <229921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229921#issuecomment-1536043261
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

greetings ! 

using latest master 416ffcd08f1f16211130cd9571f74322e98ecef6

nix-build -A curl
nix-tree ./result-bin/

shows that closure size is 53Mb, and no gcc

can you test against same commit ? maybe its fixed, or maybe something else pulls in gcc
