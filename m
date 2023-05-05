From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb has gcc in runtime closure
Date: Fri, 05 May 2023 15:24:48 +0000
Message-ID: <129236.c1536422136@nixpkgs.nixlore.dev>
In-Reply-To: <129236@nixpkgs.nixlore.dev>
References: <129236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129236#issuecomment-1536422136
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

only a gcc.lib dependency remains which is ok

`/nix/store/dg8rnzij70blnn9cqxdvan1wwmqg167b-mariadb-server-10.6.12            	206.8M	453.6M`

the less dependency is intentional and added in wrapProgram
