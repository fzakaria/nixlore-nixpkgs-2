From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Allow user to override -target for clang
Date: Thu, 09 Jun 2022 16:15:14 +0000
Message-ID: <176152.c1151336406@nixpkgs.nixlore.dev>
In-Reply-To: <176152@nixpkgs.nixlore.dev>
References: <176152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176152#issuecomment-1151336406
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It *looks* like the fail is in the case that handles -I/, -I, -L/, -L, -isystem. My build is still going, but I'm pretty sure it would have failed by now. I'll wait until this build is done and then go about debugging why that case is failing. Of course its the one that was "obvious" and I didn't try testing ... :grin:
