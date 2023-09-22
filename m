From: "undefined-moe" <undefined-moe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: 1.10.5 -> 1.10.6
Date: Fri, 22 Sep 2023 11:40:07 +0000
Message-ID: <251377.c1731275064@nixpkgs.nixlore.dev>
In-Reply-To: <251377@nixpkgs.nixlore.dev>
References: <251377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251377#issuecomment-1731275064
X-GitHub-Login: undefined-moe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For example, in that repo, there's source code for package @mongosh/autocomplete, so the lock will mark this packages existence, and simply link the source code to node_modules, instead of downloading from npm. So for this kind of packages, there won't be information like hashes. And this will cause an error (as you are not bringing this source code folder into your build process) when mongosh depends on that package.
