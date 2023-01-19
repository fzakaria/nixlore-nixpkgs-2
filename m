From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] locate-dominating-file: init 0.0.1
Date: Thu, 19 Jan 2023 13:55:20 +0000
Message-ID: <210256.c1397017570@nixpkgs.nixlore.dev>
In-Reply-To: <210256@nixpkgs.nixlore.dev>
References: <210256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210256#issuecomment-1397017570
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The case is just the reverse: the tests ran OK on Arm, but failed on x86.

My suggestion:

1. Disable tests (`doCheck = false`);
2. Fill a bug report issue about this.

I believe the program can be included into Nixpkgs, nonetheless.
