From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkedin-matrix: init at 0.5.1
Date: Sat, 09 Apr 2022 08:03:01 +0000
Message-ID: <134816.c1093792611@nixpkgs.nixlore.dev>
In-Reply-To: <134816@nixpkgs.nixlore.dev>
References: <134816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134816#issuecomment-1093792611
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, currently fails to build due to an update in `mautrix`.
```
ERROR: Could not find a version that satisfies the requirement mautrix<0.11.0,>=0.10.3 (from linkedin-matrix) (from versions: none)
```
Updating `linkedin-matrix` to version [0.5.2](https://gitlab.com/beeper/linkedin/-/releases) should help.
