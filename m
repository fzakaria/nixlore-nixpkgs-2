From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.rapidfuzz: 2.0.8 -> 2.0.11
Date: Sun, 24 Apr 2022 15:05:12 +0000
Message-ID: <170017.c1107859165@nixpkgs.nixlore.dev>
In-Reply-To: <170017@nixpkgs.nixlore.dev>
References: <170017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170017#issuecomment-1107859165
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Suggest commenting out this section of `os.h` as they appear to have done in upstream master: https://github.com/taskflow/taskflow/commit/75454ae5a40abf1e095a2164cc555684d284bc20#diff-7122f106ea7deeb4027fac3a83db4a8eb748a11687574b1dc4a904faee168149

Also I just looked at the number of bundled dependencies `taskflow` has and it made me sad.
