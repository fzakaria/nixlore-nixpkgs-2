From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rure: 0.2.2 -> 0.2.2
Date: Sat, 24 Dec 2022 12:42:22 +0000
Message-ID: <207452.c1364524498@nixpkgs.nixlore.dev>
In-Reply-To: <207452@nixpkgs.nixlore.dev>
References: <207452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207452#issuecomment-1364524498
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The lock file and version can change independently, the script just fetches the most recent upstream version and then generates a lock file for it – which may change as new versions of dependencies get released.
