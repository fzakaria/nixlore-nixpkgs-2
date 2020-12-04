From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg_tileserv: 1.0.3 -> 1.0.4
Date: Fri, 04 Dec 2020 20:34:57 +0000
Message-ID: <105912.c739005226@nixpkgs.nixlore.dev>
In-Reply-To: <105912@nixpkgs.nixlore.dev>
References: <105912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105912#issuecomment-739005226
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@r-ryantm add the following:
```nix
  buildFlagsArray = [ "-ldflags=-s -w -X main.programVersion=${version}" ];
```
Otherwise `pg_tileserv -v` doesn't show version.
