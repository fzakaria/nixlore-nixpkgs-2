From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ammonite: 2.2.0 -> 2.3.8
Date: Fri, 27 Nov 2020 12:56:18 +0000
Message-ID: <105115.c734822699@nixpkgs.nixlore.dev>
In-Reply-To: <105115@nixpkgs.nixlore.dev>
References: <105115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105115#issuecomment-734822699
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both packages (2.12 and 2.13) build but won't execute. Might be a shell quoting problem?
```result/bin/amm
Error: Could not find or load main class ammonite.Main --no-remote-logging
Caused by: java.lang.ClassNotFoundException: ammonite.Main --no-remote-logging
```

Edit: probably to do with line 26
