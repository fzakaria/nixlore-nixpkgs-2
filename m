From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gfold: init at 3.0.0
Date: Sun, 09 Jan 2022 15:01:44 +0000
Message-ID: <153893.c1008313878@nixpkgs.nixlore.dev>
In-Reply-To: <153893@nixpkgs.nixlore.dev>
References: <153893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153893#issuecomment-1008313878
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The utility shells out to the Git CLI during execution - is `makeWrapper` the best preferred approach for this concern?

Yes. If it needs the `git` tool in `$PATH`, then it needs to be wrapped.
