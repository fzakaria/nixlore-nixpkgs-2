From: "undefined-moe" <undefined-moe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongosh: 1.10.5 -> 1.10.6
Date: Fri, 22 Sep 2023 11:33:36 +0000
Message-ID: <251377.c1731267842@nixpkgs.nixlore.dev>
In-Reply-To: <251377@nixpkgs.nixlore.dev>
References: <251377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251377#issuecomment-1731267842
X-GitHub-Login: undefined-moe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well in that github repo, the package-lock.json controls the  whole monorepo workspace (many different packages under packages/ folder, not only mongosh), and it has a different layout compared to normal installs. I agree that maintaining a huge lockfile is really stupid but I don't have other solutions.
