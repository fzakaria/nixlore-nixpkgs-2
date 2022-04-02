From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] graalvmXX-ce: new update script & init on aarch64-darwin
Date: Sat, 02 Apr 2022 16:48:21 +0000
Message-ID: <166537.c1086675821@nixpkgs.nixlore.dev>
In-Reply-To: <166537@nixpkgs.nixlore.dev>
References: <166537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166537#issuecomment-1086675821
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is a good PR to start. `aarch64-darwin` is failing for `babashka`, but we can always fix this on `master` (since it didn't even try to build before).
