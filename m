From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: disable tests for darwin
Date: Wed, 13 Apr 2022 23:01:33 +0000
Message-ID: <168548.c1098558109@nixpkgs.nixlore.dev>
In-Reply-To: <168548@nixpkgs.nixlore.dev>
References: <168548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168548#issuecomment-1098558109
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also there's a failure on ofborg:
`error: /nix/store/pwhphirdivv0f3zylhq20mvc0kk5m9i2-cctools-binutils-darwin-949.0.1/bin/install_name_tool: changing install names or rpaths can't be redone for: /nix/store/1y08qzafnmhb5yihc92v7n5c7rx4hd1v-chicken-5.3.0/bin/chicken-install (for architecture x86_64) because larger updated load commands do not fit (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)`
